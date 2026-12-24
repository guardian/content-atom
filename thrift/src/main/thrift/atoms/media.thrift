namespace * contentatom.media
namespace java com.gu.contentatom.thrift.atom.media
#@namespace scala com.gu.contentatom.thrift.atom.media
#@namespace typescript _at_guardian.content_atom_model.media

include "shared.thrift"

typedef i64 Version

enum Platform {
  YOUTUBE = 0,
  FACEBOOK = 1,
  DAILYMOTION = 2,
  MAINSTREAM = 3,
  URL = 4
}

enum AssetType {
  AUDIO = 0,
  VIDEO = 1,
  SUBTITLES = 2
}

enum Category {
  DOCUMENTARY = 0,
  EXPLAINER = 1,
  FEATURE = 2,
  NEWS = 3,
  HOSTED = 4, // commercial content supplied by advertiser
  PAID = 5, // commercial content paid for by third-party
  LIVESTREAM = 6
}

/** how a YouTube video can be watched **/
enum PrivacyStatus {
   PRIVATE = 0, // requires login, not returned by search
   UNLISTED = 1, // requires knowledge of URL, not returned by search
   PUBLIC = 2 // can be viewed and found by search
}

/** intended presentation format for Self-Hosted videos
  * enum values are a shorthand for a collection of fine grained player attributes such as:
  * - has progress bar
  * - subtitle position
  * - click behaviour (e.g. pause or clickthrough)
  * - mute controls
  * - autoplay
  * - looping
  * etc
  * **/
enum VideoPlayerFormat {
  DEFAULT = 0,  // non-autoplay, non-looping, vanilla player with typical set of controls
  LOOP = 1,  // autoplay, looping, has progress bar and controls etc
  CINEMAGRAPH = 2,  // acts like a gif i.e. autoplay, looping, no controls
  PODCAST = 3 // much like default, but mp4 of audio only is available
}

struct Asset {
  1: required AssetType assetType
  2: required Version version
  3: required string id
  4: required Platform platform
  5: optional string mimeType
  /** video only: width and height of the video frame in pixels **/
  6: optional shared.ImageAssetDimensions dimensions
  /** video only: width:height ratio of the video frame **/
  7: optional string aspectRatio
  8: optional i64 duration // seconds
  /** video only: if a video has non-silent audio tracks **/
  9: optional bool hasAudio
  /** e.g. "avc1.64001e". See https://developer.mozilla.org/en-US/docs/Web/API/WebCodecs_API/Codec_selection **/
  10: optional set<string> codecs
}

struct PlutoData {
  1: optional string commissionId
  2: optional string projectId
  3: optional string masterId
}

struct IconikData {
  1: optional string workingGroupId
  2: optional string commissionId
  3: optional string projectId
  4: optional string masterPlaceholderId
}

struct YoutubeData {
  1: required string title
  2: optional string description
}
 
struct SelfHostData {
  1: optional VideoPlayerFormat videoPlayerFormat
}

struct Metadata {
  /**
    * tags to be applied to the YouTube video
    * https://developers.google.com/youtube/v3/docs/videos#snippet.tags[]
    * **/
  1: optional list<string> tags

  /**
    * YouTube video category
    * https://developers.google.com/youtube/v3/docs/videos#snippet.categoryId
    * **/
  2: optional string categoryId

  3: optional string license

  /** are comments enabled on the YouTube video **/
  4: optional bool commentsEnabled

  /** the channel the YouTube video is in **/
  5: optional string channelId

  /** how a YouTube video can be watched **/
  6: optional PrivacyStatus privacyStatus

  /** when the PrivacyStatus will change to Private **/
  7: optional shared.DateTime expiryDate

  /** where the master is in Pluto **/
  8: optional PlutoData pluto

  9: optional YoutubeData youtube

  10: optional SelfHostData selfHost

  11: optional IconikData iconik
}

struct RelatedContent {
  1: required string url
  2: optional string title
}

struct MediaAtom {
  2: required list<Asset> assets
  3: optional Version activeVersion

  /** video title aka headline **/
  4: required string title

  5: required Category category

  /** DEPRECATED in favour of `Metadata.pluto` **/
  6: optional string plutoProjectId

  7: optional i64 duration // seconds

  /** video source **/
  8: optional string source

  /** DEPRECATED **/
  9: optional string posterUrl

  /** video description aka standfirst **/
  10: optional string description

  11: optional Metadata metadata

  /** poster image of the video on YouTube and in article **/
  12: optional shared.Image posterImage

  /** trail text of the (optional) Composer page **/
  14: optional string trailText

  /** byline of the (optional) Composer page **/
  15: optional list<string> byline

  /** commissioning desk of the (optional) Composer page **/
  16: optional list<string> commissioningDesks

  /** tags of the (optional) Composer page **/
  17: optional list<string> keywords

  /** trail image of the (optional) Composer page **/
  18: optional shared.Image trailImage

  /** optimised for web of the (optional) Composer page **/
  19: optional bool optimisedForWeb

  /** comments enabled of the (optional) Composer page **/
  20: optional bool commentsEnabled

  /** suppress related content of the (optional) Composer page **/
  21: optional bool suppressRelatedContent

  /** optional override (of poster image) for the YouTube thumbnail **/
  22: optional shared.Image youtubeOverrideImage

  /** determines what assets can be included in the atom **/
  23: optional Platform platform

  /** additional credits be shown separately in (optional) Composer page **/
  24: optional string credits

  /** links to related content to be shown alongside the media atom **/
  25: optional list<RelatedContent> relatedContent
}
