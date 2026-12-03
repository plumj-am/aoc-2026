#!/usr/bin/env nu
def main [] { help main }

def is-hash [r: int, c: int]: list<any> -> bool {
   get --optional $r | get --optional $c | $in == "#"
}

def solve [] {
   let grid = open input.txt
   | str trim
   | lines
   | split chars

   let size = [
      ($grid | length)
      ($grid | first | length)
   ] | math max

   $grid
   | enumerate
   | each {|row|
      $row.item
      | enumerate
      | where item == "#"
      | each {|cell|
         let r = $row.index
         let c = $cell.index

         1..<$size
         | where {|o|
            (   ($grid | is-hash $r        ($c + $o))
            and ($grid | is-hash ($r + $o) $c)
            and ($grid | is-hash ($r + $o) ($c + $o)))
         }
         | length
      }
   }
   | flatten
   | math sum
}

def "main part1" [] { solve }
def "main part2" [] { }
