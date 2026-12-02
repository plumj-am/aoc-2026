#!/usr/bin/env nu
def main [] { help main }

const ORDER = "roygbv"
const LEN = $ORDER | str length

def solve []: string -> int {
   split chars
   | each {|c| $ORDER | str index-of $c }
   | prepend 0 # start on 'r'
   | window 2
   | each {|p| ((($p.1 - $p.0 - 1 + $LEN) mod $LEN) + 1) }
   | math sum
}

def best-score []: string -> int {
   let chars = split chars
   let uniques = $chars | uniq
   let repeats = ($chars | length) - ($uniques | length)
   let best = $uniques
   | permutations
   | each {|order| $order | str join | solve }
   | math max

   $best + $repeats * $LEN
}

def "main part1" [] { open input.txt | str trim | solve }
def "main part2" [] { open input.txt | str trim | best-score }
