ensure_env_vars(env_vars: ['FR_AAB_PATH'])

$metadata_common_params = {
  package_name: "com.risencode.bible_feed",
  track: 'internal',
  # 'draft' is the ONLY status allowed for an app that hasn't been reviewed yet
  # release_status: 'draft',
  metadata_path: "fastlane/metadata/android",
  skip_upload_apk: true,
  skip_upload_aab: true,
  skip_upload_changelogs: true,
  check_superseded_tracks: false,
  validate_only: false,
  version_code: $vcode,
}

desc "Upload text metadata (title, short description, full description)"
lane :upload_metadata_text do
  supply(
    **$metadata_common_params.merge(
      skip_upload_images: true,
      skip_upload_screenshots: true,
    )
  )
end

desc "Upload screenshots (phone, 7-inch, 10-inch)"
lane :upload_metadata_screenshots do
  supply(
    **$metadata_common_params.merge(
      skip_upload_images: true,
      skip_upload_screenshots: false,
      skip_upload_metadata: true,
    )
  )
end

desc "Upload images (feature graphic, icon)"
lane :upload_metadata_images do
  supply(
    **$metadata_common_params.merge(
      skip_upload_images: false,
      skip_upload_screenshots: true,
      skip_upload_metadata: true,
    )
  )
end

desc "Deploy to Google Play internal"
lane :gplay_internal do
  upload_to_play_store(
    aab: ENV['FR_AAB'],
    # mapping_paths: [ENV['MAPPING_FILE_PATH']],
    release_status: 'draft',
    skip_upload_aab: false,
    skip_upload_images: true,
    skip_upload_screenshots: true,
    track: 'internal',
    version_code: $vcode,
  )
end

# desc "Promote internal test to closed"
# lane :gplay_promote_internal_to_closed do
#   upload_to_play_store(
#     aab: ENV['FR_AAB'],
#     release_status: 'draft',
#     skip_upload_aab: true,
#     skip_upload_metadata: true,
#     skip_upload_changelogs: true,
#     skip_upload_images: true,
#     skip_upload_screenshots: true,
#     track: 'internal',
#     track_promote_to: "alpha",
#     version_code: $vcode,
#   )
# end
