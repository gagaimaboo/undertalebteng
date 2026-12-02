DT Chapter 2: Even Stronger  v@VERSION@  (xdelta patch)

What's in here
  chapter2_windows/even_stronger.xdelta   the patch for Chapter 2's data.win
  chapter2_windows/even_stronger/         music and art the mod loads while it runs

How to install
  1. Back up DELTARUNE/chapter2_windows/data.win (copy it somewhere safe).
  2. Patch it with Delta Patcher (in the DeltaPatcher folder, if your zip came with it):
       - "Original file": DELTARUNE/chapter2_windows/data.win
       - "XDelta patch":  chapter2_windows/even_stronger.xdelta from this zip
       - press "Apply patch". It patches data.win in place.
     (Any xdelta tool works: xdelta UI, or  xdelta3 -d -s data.win even_stronger.xdelta data_new.win
     and then rename data_new.win to data.win.)
  3. Copy the even_stronger folder into DELTARUNE/chapter2_windows/ (next to data.win).
  4. Start Chapter 2 on a NEW file.

The patch only fits one exact data.win:
  your data.win must have MD5  @SRCMD5@
  after patching it should be  @OUTMD5@
If yours is different (another DELTARUNE version), the xdelta tool will refuse it.

To uninstall, put your backed-up data.win back.
