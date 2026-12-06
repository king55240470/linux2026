#!/bin/bash
hour = `date  +%H`//注意：date 后有空格
  case $hour in
 0[1-9] | 1[01] )
        echo "Good morining !!"
        ;;
1[234567] )
        echo "Good afternoon !!"
        ;;
 * )
        echo "Good evening !! "
        ;;
esac
