#!/bin/bash
# final.sh outdir testset-prefix seeds...   Runs every version on one combined test file. Each run waits for the shared heavy-job slot.
# RUNNER may hold a command that queues or limits each run. A finished run is kept, so the script can be restarted after an interruption without rerunning or changing anything.
out=$1 set=$2; shift 2; mkdir -p $out
one(){ t=$1 a=$2 f=$3; shift 3; [ -f $out/$t.done ] && return; for try in 1 2 3; do ( ulimit -v 480000; $RUNNER /usr/bin/time -f "cpu %U user %S system seconds, peak memory %M kB" ./opt arm $a practice data/practice.src test $f P 6000000 B 20000 "$@" > $out/$t.tsv 2> $out/$t.err ) && { date -u +%FT%TZ > $out/$t.done; return; }; echo "RETRY $t after try $try" >> $out/RETRIES.txt; done; echo "FAILED $t" >> $out/FAILED.txt; }
first3=$(echo $* | cut -d' ' -f1-3)
for s in $*; do
  g="data/$set.src rounds 5 seed $s"
  one G5.$s       GUIDE $g fb 2
  one SAMEBOOK.$s GUIDE $g fb 6
  one READALL.$s  GUIDE data/$set.src rounds 1 seed $s fb 2
  one G3.$s       GUIDE $g fb 2 gen 3
  one COUNTS.$s   GUIDE $g fb 3
  one ENUM.$s     ENUM  data/$set.src seed $s
  one G0.$s       ENUM  data/$set.src seed $s P 0
  one SMALL.$s    GUIDE $g fb 2 P 300000
  one SMALLENUM.$s ENUM data/$set.src seed $s P 300000
  for k in 1 2; do [ -f data/${set}_$k.src ] && one DIRECT$k.$s DIRECT data/${set}_$k.src seed $s own 1; done
  for k in 1 2; do [ -f data/${set}_$k.src ] && one DIRECTB$k.$s DIRECT data/${set}_$k.src seed $s own 1 P $((20000*$(wc -l < data/${set}_$k.src))); done
  case " $first3 " in *" $s "*) one FROZEN.$s GUIDE $g fb 1; one G1.$s GUIDE $g fb 2 gen 1; one HAND.$s GUIDE $g fb 4; one PLAIN.$s GUIDE $g fb 2 order 0;; esac
done
[ -f $out/FAILED.txt ] || date -u +%FT%TZ > $out/COMPLETE
