#!/usr/bin/env -S nu --stdin
def main [] { help main }

def solve [--desc]: string -> int {
   lines
   | uniq --count
   | sort-by count --reverse=$desc
   | (first 3).value
   | into int
   | math product
}

def "main part1" [] { solve --desc }
def "main part2" [] { solve }
