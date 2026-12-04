#!/usr/bin/env nu
def main [] { help main }

def solve [] {
   lines
   | each {
      let chars = $in | split chars
      1..($chars | length)
      | where {|p|
         | seq 0 ($p - 1)
         | all {|c|
            $chars
            | skip $c
            | every $p
            | ($in | where $it != "?" | uniq | length) <= 1
         }
      }
      | first
   }
   | math sum
}

def "main part1" [] { open input.txt | solve }
def "main part2" [] { open input.txt | str replace --all (char nl) "" | solve }
