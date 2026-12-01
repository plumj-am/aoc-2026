#!/usr/bin/env -S nu --stdin
def main [] { help main }

def "main part1" []: string -> int {
   lines
   | uniq --count
   | sort-by count
   | (last 3).value
   | into int
   | math product
}

def "main part2" []: string -> int {
   lines
   | uniq --count
   | sort-by count
   | (first 3).value
   | into int
   | math product
}
