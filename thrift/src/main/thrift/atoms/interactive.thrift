namespace * contentatom.interactive
namespace java com.gu.contentatom.thrift.atom.interactive
#@namespace scala com.gu.contentatom.thrift.atom.interactive
#@namespace typescript _at_guardian.content_atom_model.interactive

enum Audience {
  EDITORIAL = 0
  ATOM_DEVELOPER = 1
}

struct TextDataType {
  1: optional string defaultValue
}

struct RichTextDataType {
  1: optional string defaultValue
}

struct NumberDataType {
  1: optional double defaultValue
  2: optional double min
  3: optional double max
}

struct EnumOption {
  1: required string value
  2: optional string label
}

struct EnumDataType {
  1: required list<EnumOption> options
  /* should match the value of one of the options */
  2: optional string defaultValue
}

struct BooleanDataType {
  1: optional bool defaultValue
}

union DataType {
  1: TextDataType text
  2: RichTextDataType richText
  3: NumberDataType number
  4: EnumDataType enumeration
  5: BooleanDataType boolean
}

struct CustomDataDefinition {
  1: required string id
  2: required DataType dataType
  3: optional string name
  4: optional string description
  5: required Audience audience = Audience.EDITORIAL
}

struct InteractiveAtom {
  /* the unique ID will be stored in the `atom` data*/
  1: required string type
  2: required string title
  3: required string css
  4: required string html
  5: optional string mainJS
  6: optional string docData

  /*
  When an interactive is within an amp-iframe,
  a placeholder field is required to for the iframe to be displayed at the top of the AMP.
  See here: https://amp.dev/documentation/components/amp-iframe/ for more information.
   */
  7: optional string placeholderUrl
  8: optional list<CustomDataDefinition> customDataDefinitions = []
  9: optional string repoUrl
}
