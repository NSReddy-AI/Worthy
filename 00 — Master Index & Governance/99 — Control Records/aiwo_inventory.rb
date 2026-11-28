#!/usr/bin/env ruby
require "digest"
require "json"
require "time"

ROOT = "/Users/Nadish/Downloads/Worthy AI Creative Studio — Master Planning & Backup"
LEGACY = File.join(ROOT, "Legacy")
FRAMEWORK = File.join(ROOT, "WORTHY — Product Strategy, Architecture & Delivery Framework")
OUT = File.join(FRAMEWORK, "00 — Master Index & Governance", "99 — Control Records")

def sha256(path)
  d = Digest::SHA256.new
  File.open(path, "rb") { |io| while (chunk = io.read(1024 * 1024)); d.update(chunk); end }
  d.hexdigest
end

def terms(path)
  n = File.basename(path).downcase
  %w[approved final complete verified reconciled provisional checkpoint recovery copy].select { |t| n.include?(t) }
end

def ids(path)
  path.scan(/\b(?:P\d{2}(?:-D\d{2})?|CF\d{2}|AQ\d{2}|CP\d{3}|B\d{2}|C\d{2}(?:\.\d+)?)\b/i).uniq
end

def scan(root, world)
  Dir.glob(File.join(root, "**", "*"), File::FNM_DOTMATCH).select { |p| File.file?(p) && File.basename(p) != ".DS_Store" }.sort.map do |path|
    {
      "world" => world,
      "relative_path" => path.delete_prefix(root + File::SEPARATOR),
      "basename" => File.basename(path),
      "extension" => File.extname(path).downcase.delete_prefix("."),
      "bytes" => File.size(path),
      "sha256" => sha256(path),
      "identifiers" => ids(path),
      "filename_claim_terms" => terms(path)
    }
  end
end

legacy = scan(LEGACY, "legacy")
framework = scan(FRAMEWORK, "framework")
all = legacy + framework
groups = all.group_by { |r| r["sha256"] }
legacy_hashes = legacy.map { |r| r["sha256"] }.uniq
framework_hashes = framework.map { |r| r["sha256"] }.uniq
cross = groups.values.select { |g| g.map { |r| r["world"] }.uniq.length == 2 }
dups = groups.values.select { |g| g.count { |r| r["world"] == "framework" } > 1 }
counts = {
  "legacy_files" => legacy.length,
  "framework_files" => framework.length,
  "legacy_unique_hashes" => legacy_hashes.length,
  "framework_unique_hashes" => framework_hashes.length,
  "legacy_hashes_missing_from_framework" => (legacy_hashes - framework_hashes).length,
  "cross_world_hash_groups" => cross.length,
  "framework_duplicate_hash_groups" => dups.length,
  "status_claim_files" => (legacy + framework).count { |r| !r["filename_claim_terms"].empty? }
}
report = {"generated_at" => Time.now.utc.iso8601, "counts" => counts, "legacy" => legacy, "framework" => framework, "cross_world_matches" => cross, "framework_duplicate_groups" => dups}
File.write(File.join(OUT, "AIWO_Source_Inventory.json"), JSON.pretty_generate(report) + "\n")
summary = ["# AIWO Source Inventory and Coverage Report", "", "Generated: #{report["generated_at"]}", "", "## Counts", "", "| Measure | Result |", "|---|---:|"]
counts.each { |k, v| summary << "| #{k.tr("_", " ")} | #{v} |" }
summary += ["", "## Evidence rule", "", "Filename terms are claims only. Approval, completion, verification, reconciliation, and recovery state require supporting evidence records. SHA-256 coverage proves content presence, not authority or approval.", "", "## Reconciliation rule", "", "Parent completion must be calculated only from lowest-level records with evidence-backed state, using the denominator and exclusions recorded in the control ledger."]
File.write(File.join(OUT, "AIWO_Source_Inventory_Report.md"), summary.join("\n") + "\n")

parts = Dir.glob(File.join(FRAMEWORK, "Part *")).select { |p| File.directory?(p) }.sort.map do |part_path|
  part_name = File.basename(part_path)
  workstreams = Dir.glob(File.join(part_path, "*"), File::FNM_DOTMATCH).select { |p| File.directory?(p) && File.basename(p) =~ /^\d{2}\.\d{2,3} — / }.sort.map do |workstream_path|
    name = File.basename(workstream_path)
    {"name" => name, "identifier" => name.split(" — ", 2).first, "path" => workstream_path.delete_prefix(FRAMEWORK + File::SEPARATOR), "file_count" => Dir.glob(File.join(workstream_path, "**", "*"), File::FNM_DOTMATCH).count { |p| File.file?(p) && File.basename(p) != ".DS_Store" }}
  end
  {"name" => part_name, "path" => part_path.delete_prefix(FRAMEWORK + File::SEPARATOR), "workstreams" => workstreams}
end
File.write(File.join(OUT, "AIWO_Hierarchy.json"), JSON.pretty_generate({"generated_at" => Time.now.utc.iso8601, "parts" => parts}) + "\n")

baseline_nodes = parts.select { |part| part["name"] =~ /^Part (0[1-9]|1[0-2]) — / }.flat_map do |part|
  part_id = part["name"][/^Part (\d{2})/, 1]
  part["workstreams"].reject { |w| w["identifier"] == "01.00" }.map do |w|
    {"id" => w["identifier"], "parent_id" => "PART-#{part_id}", "node_type" => "baseline_workstream", "title" => w["name"].split(" — ", 2).last, "source_path" => w["path"], "observed_file_count" => w["file_count"], "hierarchy_evidence" => "Curated directory entry; establishes local title and placement only.", "development_state" => "unknown", "approval_state" => "unknown", "verification_state" => "unknown", "dependency_state" => "unknown", "evidence_refs" => [], "mapping_state" => "structural mapping; original baseline authority and document-level evidence not yet confirmed"}
  end
end
id_numbers = baseline_nodes.map { |n| n["id"].split(".", 2).last.to_i }.sort
baseline_sequence_matches = baseline_nodes.length == 130 && id_numbers == (1..130).to_a
support_nodes = parts.select { |part| part["name"].start_with?("Part 13 —") }.flat_map do |part|
  part["workstreams"].map { |w| {"id" => w["identifier"], "parent_id" => "PART-13", "node_type" => "supplementary_research_workstream", "title" => w["name"].split(" — ", 2).last, "source_path" => w["path"], "observed_file_count" => w["file_count"], "development_state" => "unknown", "approval_state" => "unknown", "verification_state" => "unknown", "dependency_state" => "unknown", "evidence_refs" => []} }
end
support_nodes.concat(parts.flat_map { |part| part["workstreams"].select { |w| w["identifier"] == "01.00" }.map { |w| {"id" => w["identifier"], "parent_id" => "PART-01", "node_type" => "supporting_source_collection", "title" => w["name"].split(" — ", 2).last, "source_path" => w["path"], "observed_file_count" => w["file_count"], "development_state" => "not_applicable", "approval_state" => "not_applicable", "verification_state" => "not_applicable", "dependency_state" => "not_applicable", "evidence_refs" => []} } })
ledger = {"generated_at" => Time.now.utc.iso8601, "source" => "Local curated framework directory hierarchy plus AIWO-Master-Scope-PRO-v1.1 scope counts", "status" => "initial structural ledger; not yet a source-verified deliverable register", "baseline_count" => baseline_nodes.length, "baseline_ids_match_contiguous_01_to_130" => baseline_sequence_matches, "baseline_nodes" => baseline_nodes, "supplementary_nodes_not_counted_in_130" => support_nodes}
File.write(File.join(OUT, "AIWO_Baseline_130_Initial_Ledger.json"), JSON.pretty_generate(ledger) + "\n")

hierarchy_lines = ["# AIWO Hierarchy Inventory", "", "Generated: #{Time.now.utc.iso8601}", ""]
parts.each do |part|
  hierarchy_lines << "## #{part["name"]}"
  hierarchy_lines << ""
  part["workstreams"].each { |w| hierarchy_lines << "- `#{w["identifier"]}` #{w["name"].split(" — ", 2).last} — #{w["file_count"]} files" }
  hierarchy_lines << ""
end
File.write(File.join(OUT, "AIWO_Hierarchy_Inventory.md"), hierarchy_lines.join("\n"))
empty = parts.flat_map { |part| part["workstreams"].select { |w| w["file_count"] == 0 }.map { |w| {"part" => part["name"], "workstream" => w["name"], "path" => w["path"]} } }
gap_lines = ["# AIWO Hierarchy Coverage Gaps", "", "These are structural gaps only: the workstream folder exists but currently contains no files. They are not proof that the workstream is unplanned; source evidence may still exist in Legacy and must be reconciled by identifier.", "", "| Part | Workstream | Curated path |", "|---|---|---|"]
empty.each { |g| gap_lines << "| #{g["part"]} | #{g["workstream"]} | `#{g["path"]}` |" }
gap_lines << "" << "Total empty curated workstreams: #{empty.length}"
File.write(File.join(OUT, "AIWO_Hierarchy_Coverage_Gaps.md"), gap_lines.join("\n") + "\n")
File.write(File.join(OUT, "AIWO_Baseline_130_Initial_Ledger_Report.md"), ["# Initial Baseline Workstream Ledger", "", "Generated: #{ledger["generated_at"]}", "", "The curated directory structure contains #{baseline_nodes.length} Parts 01–12 workstream folders after excluding the separate `01.00` source/consolidation folder. IDs #{id_numbers.first}-#{id_numbers.last} are #{baseline_sequence_matches ? "a contiguous 130-item sequence" : "not a contiguous 1–130 sequence"}. This supports structural reconciliation of the scope count only; it does not prove every title matches an original approved deliverable or establish development, approval, verification, or dependency status.", "", "Part 13 and `01.00` are retained as supplementary/supporting records and are not counted among the 130 baseline workstreams. Every status dimension remains unknown until document evidence is reconciled.", "", "See [JSON ledger](./AIWO_Baseline_130_Initial_Ledger.json) for all IDs, titles, parent links, source paths, file counts, and explicit unknown states."].join("\n") + "\n")
puts JSON.generate(counts.merge("baseline_workstreams" => baseline_nodes.length, "baseline_sequence_matches_1_to_130" => baseline_sequence_matches, "supplementary_nodes" => support_nodes.length))
