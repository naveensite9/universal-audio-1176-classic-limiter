# Runtime configuration loader for Universal Audio 1176 Classic Limiter.
#
# Reads settings from %LOCALAPPDATA%/Universal Audio 1176 Classic Limiter/config.json and returns
# a Settings struct. Falls back to compiled defaults on any I/O or parse
# failure.

require "json"
require "pathname"

module UniversalAudio1176
  CONFIG_DIR     = "Universal Audio 1176 Classic Limiter".freeze
  CONFIG_FILE    = "config.json".freeze
  SCHEMA_VERSION = 5

  Settings = Struct.new(
    :auto_update, :telemetry, :ui_scale,
    :log_level, :max_log_bytes, :update_channel,
    keyword_init: true,
  )

  def self.defaults
    Settings.new(
      auto_update:    true,
      telemetry:      false,
      ui_scale:       1.25,
      log_level:      "info",
      max_log_bytes:  5242880,
      update_channel: "stable",
    )
  end

  def self.config_path
    base = ENV["LOCALAPPDATA"] || Dir.home
    Pathname.new(base).join(CONFIG_DIR, CONFIG_FILE)
  end

  def self.load
    raw = config_path.read
    data = JSON.parse(raw, symbolize_names: true)
    settings = defaults
    data.each { |k, v| settings[k] = v if settings.members.include?(k) }
    settings
  rescue Errno::ENOENT, JSON::ParserError
    defaults
  end

  def self.save(settings)
    p = config_path
    p.dirname.mkpath
    p.write(JSON.pretty_generate(settings.to_h))
  end
end
