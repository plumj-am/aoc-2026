#!/usr/bin/env nu
def main [] { help main }

def is-hash [r: int, c: int]: list<any> -> bool {
   try { get --optional $r | get --optional $c | $in == "#" } catch { false }
}

def "main part1" [] {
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

def "main part2" [] {
   let grid = open input.txt
   | str trim
   | lines
   | split chars

   let trees = $grid
   | enumerate
   | each {|row|
      $row.item
      | enumerate
      | where item == "#"
      | each {|cell| {r: $row.index, c: $cell.index} }
   }
   | flatten

   $trees
   | enumerate
   | par-each {|placed|
      let a = $placed.item
      $trees
      | skip ($placed.index + 1)
      | reduce --fold 0 {|b, acc|
         $acc + (do {
            let dr = $b.r - $a.r
            let dc = $b.c - $a.c

            ((if (($grid | is-hash ($a.r - $dc) ($a.c + $dr))
              and ($grid | is-hash ($b.r - $dc) ($b.c + $dr))
             ) { 1 } else { 0 })
            +
             (if (($grid | is-hash ($a.r + $dc) ($a.c - $dr))
              and ($grid | is-hash ($b.r + $dc) ($b.c - $dr))
             ) { 1 } else { 0 }))
         })
      }
   }
   | math sum
   | $in // 4
}
