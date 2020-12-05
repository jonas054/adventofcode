task :default do
  sh 'rubocop -A --disable-uncorrectable 8*.rb'
  ruby '-I../2020 -rrainbow -rdebugging 8b.rb'
end
