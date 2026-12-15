module Yast
  class FirstbootScriptsClient < Client
    def main
      Yast.import "Directory"
      Yast.import "SCR"

      script_dir = "/usr/share/firstboot/scripts"
      return :next unless File.directory?(script_dir)

      Dir.entries(script_dir).sort.each do |entry|
        next if entry.start_with?(".")
        path = File.join(script_dir, entry)
        next unless File.file?(path) && File.executable?(path)

        Builtins.y2milestone("Executing firstboot script: %1", path)
        SCR.Execute(path(".target.bash"), path)
      end

      :next
    end
  end
end

Yast::FirstbootScriptsClient.new.main
