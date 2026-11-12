///|
/// A SARIF 2.1.0 log.
///
/// The JSON member `$schema` is exposed as `schema` because `$` is not a
/// valid MoonBit identifier.
#derive(Debug, Eq)
pub struct SarifLog {
  version : String
  schema : String?
  runs : Array[Run]
}

///|
/// A single analysis run.
#derive(Debug, Eq, ToJson, FromJson)
pub struct Run {
  tool : Tool
  results : Array[SarifResult]?
  automationDetails : RunAutomationDetails?
}

///|
/// Stable identity information for an automated run.
#derive(Debug, Eq, ToJson, FromJson)
pub struct RunAutomationDetails {
  id : String?
  guid : String?
}

///|
/// Tool metadata attached to a run.
#derive(Debug, Eq, ToJson, FromJson)
pub struct Tool {
  driver : ToolComponent
  extensions : Array[ToolComponent]?
}

///|
/// A component of an analysis tool.
#derive(Debug, Eq, ToJson, FromJson)
pub struct ToolComponent {
  name : String
  version : String?
  semanticVersion : String?
  informationUri : String?
  rules : Array[ReportingDescriptor]?
}

///|
/// Metadata describing a rule emitted by an analysis tool.
#derive(Debug, Eq, ToJson, FromJson)
pub struct ReportingDescriptor {
  id : String
  name : String?
  shortDescription : Message?
  fullDescription : Message?
  helpUri : String?
}

///|
/// Human-readable SARIF content.
#derive(Debug, Eq, ToJson, FromJson)
pub struct Message {
  text : String?
  markdown : String?
}

///|
/// A single analysis result.
#derive(Debug, Eq, ToJson, FromJson)
pub struct SarifResult {
  ruleId : String?
  ruleIndex : Int32?
  level : String?
  message : Message
  locations : Array[Location]?
  relatedLocations : Array[Location]?
  partialFingerprints : Map[String, String]?
  fingerprints : Map[String, String]?
  suppressions : Array[Suppression]?
  fixes : Array[Fix]?
  properties : Map[String, Json]?
  baselineState : String?
}

///|
/// A suppression attached to a SARIF result.
#derive(Debug, Eq, ToJson, FromJson)
pub struct Suppression {
  kind : String
  justification : String?
  location : Location?
  guid : String?
}

///|
/// A proposed fix attached to a SARIF result.
#derive(Debug, Eq, ToJson, FromJson)
pub struct Fix {
  description : Message?
  artifactChanges : Array[ArtifactChange]?
}

///|
/// A change to one artifact proposed by a fix.
#derive(Debug, Eq, ToJson, FromJson)
pub struct ArtifactChange {
  artifactLocation : ArtifactLocation
  replacements : Array[Replacement]
}

///|
/// A replacement within an artifact.
#derive(Debug, Eq, ToJson, FromJson)
pub struct Replacement {
  deletedRegion : Region
  insertedContent : ArtifactContent?
}

///|
/// A logical or physical result location.
#derive(Debug, Eq, ToJson, FromJson)
pub struct Location {
  physicalLocation : PhysicalLocation?
  message : Message?
}

///|
/// A location in an artifact such as a source file.
#derive(Debug, Eq, ToJson, FromJson)
pub struct PhysicalLocation {
  artifactLocation : ArtifactLocation?
  region : Region?
}

///|
/// Identifies an artifact using a URI.
#derive(Debug, Eq, ToJson, FromJson)
pub struct ArtifactLocation {
  uri : String?
  uriBaseId : String?
  index : Int32?
}

///|
/// A source region. Line and column values are one-based in SARIF.
#derive(Debug, Eq, ToJson, FromJson)
pub struct Region {
  startLine : Int32?
  startColumn : Int32?
  endLine : Int32?
  endColumn : Int32?
  snippet : ArtifactContent?
}

///|
/// Embedded artifact content.
#derive(Debug, Eq, ToJson, FromJson)
pub struct ArtifactContent {
  text : String?
  binary : String?
}

///|
pub extend ArtifactChange with Debug::{to_repr}

///|
pub extend ArtifactChange with FromJson::{from_json}

///|
pub extend ArtifactChange with ToJson::{to_json}

///|
pub extend ArtifactChange with Eq::{not_equal, equal}

///|
pub extend ArtifactContent with Debug::{to_repr}

///|
pub extend ArtifactContent with FromJson::{from_json}

///|
pub extend ArtifactContent with ToJson::{to_json}

///|
pub extend ArtifactContent with Eq::{not_equal, equal}

///|
pub extend ArtifactLocation with Debug::{to_repr}

///|
pub extend ArtifactLocation with FromJson::{from_json}

///|
pub extend ArtifactLocation with ToJson::{to_json}

///|
pub extend ArtifactLocation with Eq::{not_equal, equal}

///|
pub extend Fix with Debug::{to_repr}

///|
pub extend Fix with FromJson::{from_json}

///|
pub extend Fix with ToJson::{to_json}

///|
pub extend Fix with Eq::{not_equal, equal}

///|
pub extend Location with Debug::{to_repr}

///|
pub extend Location with FromJson::{from_json}

///|
pub extend Location with ToJson::{to_json}

///|
pub extend Location with Eq::{not_equal, equal}

///|
pub extend Message with Debug::{to_repr}

///|
pub extend Message with FromJson::{from_json}

///|
pub extend Message with ToJson::{to_json}

///|
pub extend Message with Eq::{not_equal, equal}

///|
pub extend PhysicalLocation with Debug::{to_repr}

///|
pub extend PhysicalLocation with FromJson::{from_json}

///|
pub extend PhysicalLocation with ToJson::{to_json}

///|
pub extend PhysicalLocation with Eq::{not_equal, equal}

///|
pub extend Region with Debug::{to_repr}

///|
pub extend Region with FromJson::{from_json}

///|
pub extend Region with ToJson::{to_json}

///|
pub extend Region with Eq::{not_equal, equal}

///|
pub extend Replacement with Debug::{to_repr}

///|
pub extend Replacement with FromJson::{from_json}

///|
pub extend Replacement with ToJson::{to_json}

///|
pub extend Replacement with Eq::{not_equal, equal}

///|
pub extend ReportingDescriptor with Debug::{to_repr}

///|
pub extend ReportingDescriptor with FromJson::{from_json}

///|
pub extend ReportingDescriptor with ToJson::{to_json}

///|
pub extend ReportingDescriptor with Eq::{not_equal, equal}

///|
pub extend Run with Debug::{to_repr}

///|
pub extend Run with FromJson::{from_json}

///|
pub extend Run with ToJson::{to_json}

///|
pub extend Run with Eq::{not_equal, equal}

///|
pub extend RunAutomationDetails with Debug::{to_repr}

///|
pub extend RunAutomationDetails with FromJson::{from_json}

///|
pub extend RunAutomationDetails with ToJson::{to_json}

///|
pub extend RunAutomationDetails with Eq::{not_equal, equal}

///|
pub extend SarifLog with Debug::{to_repr}

///|
pub extend SarifLog with FromJson::{from_json}

///|
pub extend SarifLog with ToJson::{to_json}

///|
pub extend SarifLog with Eq::{not_equal, equal}

///|
pub extend SarifResult with Debug::{to_repr}

///|
pub extend SarifResult with FromJson::{from_json}

///|
pub extend SarifResult with ToJson::{to_json}

///|
pub extend SarifResult with Eq::{not_equal, equal}

///|
pub extend Suppression with Debug::{to_repr}

///|
pub extend Suppression with FromJson::{from_json}

///|
pub extend Suppression with ToJson::{to_json}

///|
pub extend Suppression with Eq::{not_equal, equal}

///|
pub extend Tool with Debug::{to_repr}

///|
pub extend Tool with FromJson::{from_json}

///|
pub extend Tool with ToJson::{to_json}

///|
pub extend Tool with Eq::{not_equal, equal}

///|
pub extend ToolComponent with Debug::{to_repr}

///|
pub extend ToolComponent with FromJson::{from_json}

///|
pub extend ToolComponent with ToJson::{to_json}

///|
pub extend ToolComponent with Eq::{not_equal, equal}
