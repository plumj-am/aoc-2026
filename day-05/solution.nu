#!/usr/bin/env nu
def main [] { help main }

def parse-ops []: nothing -> list<closure> {
   open input.txt
   | split row --regex '[\[\]\s]+'
   | compact --empty
   | each {|button|
      match $button {
         "oct"                            => { { $in | format number --no-prefix | get octal | into int } }
         "bksp"                           => { { $in // 10 } }
         $x if ($x | str starts-with "*") => { { $in * ($x | str substring 1.. | into int) } }
         $x if ($x | str starts-with "/") => { { $in // ($x | str substring 1.. | into int) } }
         $x if $x =~ "->"                 => { let parts = $x | split row "->"
                                               { $in | into string | str replace --all $parts.0 $parts.1 | try { into int } | default 0 } }
         _                                => { { $in * 10 + ($button | into int) } }
      }
   }
}

def "main part1" []: nothing -> int {
   let ops = parse-ops

   1..3
   | reduce --fold [0] {|_, acc|
      $acc
      | do {
         let current = $in
         $ops
         | each {|op| $current | each $op }
         | flatten
         | union $current
      }
   }
   | math sum
}

def "main part2" []: nothing -> int {
   let ops = parse-ops
   mut seen = [0]
   mut front = [0]

   while ($front | is-not-empty) {
      let cur_front = $front
      let cur_seen = $seen

      let next = $ops
      | each {|op| $cur_front | each $op }
      | flatten
      | where ($it <= 9999) and ($it not-in $cur_seen)
      | uniq

      $seen = $next | append $cur_seen
      $front = $next
   }

   $seen | math sum
}
