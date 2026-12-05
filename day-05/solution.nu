#!/usr/bin/env nu
def main [] { help main }

def solve [steps: int] {
   let ops = open input.txt
   | split row --regex '[\[\]\s]+'
   | compact --empty
   | par-each {|b|
      match $b {
         "oct"                            => { { $in | format number | get octal | str replace "0o" "" | into int } }
         "bksp"                           => { { $in // 10 } }
         $x if ($x | str starts-with "*") => { { $in * ($x | str substring 1.. | into int) } }
         $x if ($x | str starts-with "/") => { { $in // ($x | str substring 1.. | into int) } }
         $x if $x =~ "->"                 => { let parts = $x | split row "->"
                                               { $in | into string | str replace --all $parts.0 $parts.1 | try { into int } | default 0 } }
         _                                => { { $in * 10 + ($b | into int) } }
      }
   }

   1..$steps
   | reduce --fold [0] {|_, acc|
      $acc
      | do {
         let current = $in
         $ops
         | par-each {|op| $current | each $op }
         | flatten
         | union $current
      }
   }
   | math sum
}

def "main part1" [] { solve 3 }
def "main part2" [] { }
