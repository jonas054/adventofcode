task :default do
  sh 'rubocop -A --disable-uncorrectable 9*.rb'
  ruby 'test_9b.rb'
  ruby '-I../2020 -rrainbow -rdebugging 9b.rb'
end
