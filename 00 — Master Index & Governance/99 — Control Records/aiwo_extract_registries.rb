#!/usr/bin/env ruby
require "csv"
require "digest"
require "json"
require "open3"
require "rexml/document"
require "time"

ROOT = "/Users/Nadish/Downloads/Worthy AI Creative Studio — Master Planning & Backup"
FRAMEWORK = File.join(ROOT, "WORTHY — Product Strategy, Architecture & Delivery Framework")
PART02 = File.join(FRAMEWORK, "Part 02 — Complete Functionality Planning")
PART13 = File.join(FRAMEWORK, "Part 13 — Technology Intelligence & Research")
OUT = File.join(FRAMEWORK, "00 — Master Index & Governance", "99 — Control Records")
NS = {"x" => "http://schemas.openxmlformats.org/spreadsheetml/2006/main", "r" => "http://schemas.openxmlformats.org/officeDocument/2006/relationships"}

def unzip_entry(path, entry)
  out, status = Open3.capture2("unzip", "-p", path, entry)
  raise "cannot read #{entry} in #{path}" unless status.success?
  out
end

def sha256(path)
  Digest::SHA256.file(path).hexdigest
end

def column_index(cell_ref)
  letters = cell_ref[/\A[A-Z]+/]
  letters.chars.reduce(0) { |n, c| n * 26 + c.ord - 64 } - 1
end

def shared_strings(path)
  xml = unzip_entry(path, "xl/sharedStrings.xml")
  doc = REXML::Document.new(xml)
  REXML::XPath.match(doc, "//x:si", NS).map do |si|
    REXML::XPath.match(si, ".//x:t", NS).map(&:text).join
  end
rescue
  []
end

def workbook_sheets(path)
  workbook = REXML::Document.new(unzip_entry(path, "xl/workbook.xml"))
  rels = REXML::Document.new(unzip_entry(path, "xl/_rels/workbook.xml.rels"))
  rel_targets = {}
  REXML::XPath.match(rels, "//*[local-name()='Relationship']").each do |rel|
    rel_targets[rel.attributes["Id"]] = rel.attributes["Target"]
  end
  REXML::XPath.match(workbook, "//x:sheet", NS).map do |sheet|
    target = rel_targets[sheet.attributes["r:id"]]
    target = "xl/#{target}" unless target.start_with?("/") || target.start_with?("xl/")
    {"name" => sheet.attributes["name"], "entry" => target.sub(%r{\A/}, "")}
  end
end

def worksheet_rows(path, entry, strings)
  doc = REXML::Document.new(unzip_entry(path, entry))
  REXML::XPath.match(doc, "//x:sheetData/x:row", NS).map do |row|
    values = []
    REXML::XPath.match(row, "./x:c", NS).each do |cell|
      idx = column_index(cell.attributes["r"])
      value = if cell.attributes["t"] == "inlineStr"
        REXML::XPath.match(cell, ".//x:t", NS).map(&:text).join
      else
        v = REXML::XPath.first(cell, "./x:v", NS)&.text
        cell.attributes["t"] == "s" && v ? strings[v.to_i] : v
      end
      values[idx] = value
    end
    values.pop while values.last.nil?
    values.any? { |v| v && !v.empty? } ? {"row" => row.attributes["r"].to_i, "values" => values} : nil
  end.compact
end

def scan_workbook(path)
  strings = shared_strings(path)
  sheets = workbook_sheets(path).map do |sheet|
    rows = worksheet_rows(path, sheet["entry"], strings)
    sheet.merge("rows" => rows, "nonempty_row_count" => rows.length)
  end
  {"relative_path" => path.delete_prefix(ROOT + File::SEPARATOR), "sha256" => sha256(path), "sheets" => sheets}
end

def scan_csv(path)
  {"relative_path" => path.delete_prefix(FRAMEWORK + File::SEPARATOR), "sha256" => sha256(path), "rows" => CSV.read(path, headers: false, encoding: "bom|utf-8")}
end

workbooks = (Dir.glob(File.join(PART02, "**", "*.xlsx")) + Dir.glob(File.join(PART13, "**", "*.xlsx")) + Dir.glob(File.join(ROOT, "Legacy", "**", "*C12*.xlsx")) + Dir.glob(File.join(FRAMEWORK, "**", "*C12*.xlsx"))).uniq.sort
csvs = Dir.glob(File.join(PART13, "**", "*.csv")).sort
result = {
  "generated_at" => Time.now.utc.iso8601,
  "scope_note" => "Read-only extraction of locally curated Part 02 and Part 13 workbooks/CSV registers plus all locally present C12 workbooks. It is not a full Drive audit and does not adjudicate authority or status.",
  "workbooks" => workbooks.map { |p| scan_workbook(p) },
  "csv_registers" => csvs.map { |p| scan_csv(p) }
}
File.write(File.join(OUT, "AIWO_Registry_Extract.json"), JSON.pretty_generate(result) + "\n")
lines = ["# AIWO Registry Extraction — Local Part 02, Part 13, and C12 History", "", "Generated: #{result["generated_at"]}", "", "Read-only OpenXML/CSV value extraction. The JSON contains extracted sheet/row data and source hashes. This compact report summarizes scope; formulas, workbook formatting, comments, external links, hidden state, and Drive-only sources are not adjudicated.", "", "## Workbook scope", "", "| Source | Workbook count | Worksheet count |", "|---|---:|---:|"]
groups = {"Part 02" => result["workbooks"].select { |b| b["relative_path"].include?("Part 02 —") }, "Part 13" => result["workbooks"].select { |b| b["relative_path"].include?("Part 13 —") }, "C12 history" => result["workbooks"].select { |b| b["relative_path"].include?("C12") }}
groups.each { |name, books| lines << "| #{name} | #{books.length} | #{books.inject(0) { |n, b| n + b["sheets"].length }} |" }
lines += ["", "## Workbook files", "", "| Workbook path | Worksheets | SHA-256 |", "|---|---:|---|"]
result["workbooks"].each do |book|
  lines << "| `#{book["relative_path"]}` | #{book["sheets"].length} | `#{book["sha256"]}` |"
end
lines += ["", "## Part 13 CSV registers", "", "| Register | Rows (including header) | SHA-256 |", "|---|---:|---|"]
result["csv_registers"].each { |csv| lines << "| `#{csv["relative_path"]}` | #{csv["rows"].length} | `#{csv["sha256"]}` |" }
lines += ["", "## Reconciliation limitation", "", "This extraction does not decide which workbook version is authoritative, whether rows satisfy the original 130-deliverable baseline, or whether a status is approved/verified. Those require identifier-level comparison with original baseline evidence and explicit authority records."]
File.write(File.join(OUT, "AIWO_Registry_Extract_Report.md"), lines.join("\n") + "\n")

def find_book(all_books, suffix)
  all_books.find { |b| b["relative_path"].end_with?(suffix) }
end
def find_sheet(book, name)
  book && book["sheets"].find { |s| s["name"] == name }
end
def rows_as_records(sheet)
  return [] unless sheet && sheet["rows"].length > 1
  headers = sheet["rows"].first["values"]
  sheet["rows"].drop(1).map do |row|
    headers.each_with_index.each_with_object({}) { |(header, i), h| h[header] = row["values"][i] if header }
      .merge("source_sheet_row" => row["row"])
  end
end
def field_counts(rows, key)
  rows.each_with_object(Hash.new(0)) { |r, h| h[r[key] || "<blank>"] += 1 }.sort.to_h
end

master_book = find_book(result["workbooks"], "Worthy_Master_Functionality_Registry.xlsx")
acceptance_book = find_book(result["workbooks"], "Worthy_Acceptance_Criteria_Register_v0.1.xlsx")
function_rows = rows_as_records(find_sheet(master_book, "Requirements"))
acceptance_rows = rows_as_records(find_sheet(acceptance_book, "Acceptance Criteria"))
coverage_rows = rows_as_records(find_sheet(acceptance_book, "Coverage Tracker"))
function_ledger = {
  "generated_at" => Time.now.utc.iso8601,
  "interpretation" => "Detailed functionality candidate records beneath the planning hierarchy, not the 130 baseline workstreams. Source values are preserved and do not independently establish owner approval or implementation verification.",
  "source_workbook" => {"path" => master_book && master_book["relative_path"], "sha256" => master_book && master_book["sha256"], "sheet" => "Requirements"},
  "function_count" => function_rows.length,
  "unique_function_id_count" => function_rows.map { |r| r["Function ID"] }.compact.uniq.length,
  "status_counts" => {"requirement_status" => field_counts(function_rows, "Requirement status"), "family_strategic_status" => field_counts(function_rows, "Family strategic status"), "individual_review" => field_counts(function_rows, "Individual review"), "feasibility" => field_counts(function_rows, "Feasibility"), "priority" => field_counts(function_rows, "Priority"), "release" => field_counts(function_rows, "Release"), "implementation" => field_counts(function_rows, "Implementation"), "verification" => field_counts(function_rows, "Verification"), "release_approval" => field_counts(function_rows, "Release approval")},
  "acceptance_criteria" => {"source_path" => acceptance_book && acceptance_book["relative_path"], "source_sha256" => acceptance_book && acceptance_book["sha256"], "record_count" => acceptance_rows.length, "review" => field_counts(acceptance_rows, "Review"), "feasibility" => field_counts(acceptance_rows, "Feasibility"), "verification" => field_counts(acceptance_rows, "Verification"), "records" => acceptance_rows},
  "coverage_tracker" => {"source_sheet_row_count" => coverage_rows.length, "unique_function_ids" => coverage_rows.map { |r| r["Function ID"] }.compact.uniq.length, "coverage" => field_counts(coverage_rows, "Coverage"), "criteria_count" => field_counts(coverage_rows, "Criteria count")},
  "functions" => function_rows
}
File.write(File.join(OUT, "AIWO_Functionality_Status_Ledger.json"), JSON.pretty_generate(function_ledger) + "\n")
fl = ["# Part 02 Function-Level Status Evidence", "", "Generated: #{function_ledger["generated_at"]}", "", "Source: `#{function_ledger["source_workbook"]["path"]}`; sheet `Requirements`; SHA-256 `#{function_ledger["source_workbook"]["sha256"]}`.", "", "These detailed functionality records sit beneath the 130 planning workstreams and are not a substitute for the baseline deliverable register. Values below are copied from the workbook; its governance tabs qualify individual records as proposed/open/unapproved.", "", "## Recorded function status", "", "| Dimension | Recorded values |", "|---|---|"]
function_ledger["status_counts"].each { |k, v| fl << "| #{k.tr("_", " ")} | #{v.map { |a, b| "#{a}: #{b}" }.join("; ")} |" }
fl += ["", "Unique function IDs: #{function_ledger["unique_function_id_count"]} / #{function_ledger["function_count"]}.", "", "## Acceptance coverage", "", "The V0.1 acceptance workbook states: 937 C01–C11 candidates; 126 C12 draft candidates; 1,063 total creative candidates; 77 individual criteria; 12 functions with examples; 1,051 without examples; six C12 examples only; and the remaining 120 C12 draft IDs are not enumerated in its tracker. It explicitly warns that examples do not mean criteria are complete, approved, or verified.", "", "Coverage tracker IDs: #{function_ledger["coverage_tracker"]["unique_function_ids"]}; coverage: #{function_ledger["coverage_tracker"]["coverage"].map { |k,v| "#{k}=#{v}" }.join(", ")}; criteria counts: #{function_ledger["coverage_tracker"]["criteria_count"].map { |k,v| "#{k}=#{v}" }.join(", ")}.", "", "The JSON ledger retains all function rows and acceptance criteria with source worksheet row locators. Do not roll these function states up as Part completion. Part completion requires an approved denominator and evidence-backed children at the appropriate hierarchy level.", ""]
File.write(File.join(OUT, "AIWO_Functionality_Status_Ledger_Report.md"), fl.join("\n"))

draft_c12 = result["workbooks"].select { |b| b["relative_path"].include?("Worthy_C12_Registry_Supplement_v0.12_draft.xlsx") }
consolidated_c12 = result["workbooks"].select { |b| b["relative_path"].include?("Worthy_C12_Consolidation_v1.1.xlsx") }
acceptance_overview = find_sheet(acceptance_book, "Overview")
acceptance_metrics = acceptance_overview ? acceptance_overview["rows"].map { |r| r["values"] }.compact : []
acceptance_metric_map = acceptance_metrics.each_with_object({}) { |r, h| h[r[0]] = r[1] if r.length > 1 }
c12_lines = ["# C12 Source Reconciliation Findings", "", "Generated: #{Time.now.utc.iso8601}", "", "## Observed records", "", "| Source record | Locally observed rows | Recorded count/status | SHA-256 / location notes |", "|---|---:|---|---|"]
draft_c12.each do |book|
  sheet = find_sheet(book, "C12 candidates")
  c12_lines << "| `#{book["relative_path"]}` · C12 candidates | #{sheet ? sheet["nonempty_row_count"] : "n/a"} (including header) | Draft supplement; #{sheet ? [sheet["nonempty_row_count"] - 1, 0].max : "n/a"} data rows | `#{book["sha256"]}` |"
end
consolidated_c12.each do |book|
  dash = find_sheet(book, "Dashboard")
  rows = dash ? dash["rows"].map { |r| r["values"] } : []
  total = rows.find { |r| r[0] == "Total" }
  dd = find_sheet(book, "Decision dashboard")
  dd_total = dd && dd["rows"].map { |r| r["values"] }.find { |r| r[0] == "Total" }
  reg = find_sheet(book, "Source registry")
  detail = total ? "Alternatives=#{total[1]}, historical=#{total[2]}, criteria=#{total[3]}, prior estimate=#{total[4]}, state=#{total[5]}" : "dashboard total not found"
  detail += dd_total ? "; reconciliation estimate=#{dd_total[4]}, prior estimate=#{dd_total[5]}, difference=#{dd_total[6]}" : ""
  detail += "; Source registry rows=#{reg ? reg["nonempty_row_count"] : "n/a"} including header"
  c12_lines << "| `#{book["relative_path"]}` · v1.1 consolidation | #{[dash && dash["nonempty_row_count"], dd && dd["nonempty_row_count"], reg && reg["nonempty_row_count"]].compact.join(" / ")} | #{detail} | `#{book["sha256"]}` |"
end
c12_lines += ["", "## C12 candidate-count statement in acceptance workbook", "", "The V0.1 Acceptance Criteria Register Overview records 937 C01–C11 candidates and #{acceptance_metric_map["C12 draft candidates"]} C12 draft candidates (#{acceptance_metric_map["Total creative candidates"]} combined). It also says only six C12 example IDs are enumerated in its tracker and the remaining 120 are not enumerated. The workbook reports 77 example acceptance criteria and states examples do not mean criteria are complete, approved, or verified.", "", "## Reconciliation conclusion", "", "The available files use different count bases: the C12 v0.12 supplement contains 86 data rows; the v1.1 consolidation dashboard separates 86 alternatives and six historical records, with 38 criteria, and labels the result `Part 03 HOLD`; its decision dashboard calculates 110 versus a prior estimate of 108 (difference -2). Separately, the acceptance workbook reports 126 C12 draft candidates, but enumerates only six example IDs and says 120 are absent from its tracker. These figures cannot be collapsed into one canonical C12 denominator without the authoritative original C12 source and a reviewed identity/crosswalk. Retain all records, mark the C12 scope/count reconciliation unresolved, and do not treat draft estimates as approved functionality or completion.", "", "The two located copies of the v0.12 supplement have the same SHA-256, so they are exact duplicate payloads at two source paths; retain both paths as provenance, not as two distinct data sets.", ""]
File.write(File.join(OUT, "AIWO_C12_Reconciliation.md"), c12_lines.join("\n"))
puts JSON.generate({"workbooks" => workbooks.length, "sheets" => result["workbooks"].inject(0) { |n, b| n + b["sheets"].length }, "csv_registers" => csvs.length, "csv_rows" => result["csv_registers"].inject(0) { |n, c| n + c["rows"].length}})
