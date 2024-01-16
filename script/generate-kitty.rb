#!/usr/bin/env ruby
# frozen_string_literal: true

require 'open-uri'

DIACRITICS = 'https://sw.kovidgoyal.net/kitty/_downloads/f0a0de9ec8d9ff4456206db8e0814937/rowcolumn-diacritics.txt'

runes = URI.open(DIACRITICS).read
           .lines.reject { _1.start_with?('#') }
           .map { _1.split(';').first.to_i(16) }
           .sort

ranges = runes.slice_when { |i, j| i + 1 != j }.map { |arr| arr[0]..arr[-1] }
go_ranges = ranges.map { |r| "{0x#{r.begin.to_s(16)}, 0x#{r.end.to_s(16)}}" }.join(', ')

puts <<~OUTPUT
  package runewidth

  // https://sw.kovidgoyal.net/kitty/_downloads/f0a0de9ec8d9ff4456206db8e0814937/rowcolumn-diacritics.txt
  var diacritics = table{#{go_ranges}}
OUTPUT
