function yoink_pdfs --description "eCampus-Abgaben extrahieren"
  if not set -q argv[1]
    echo "USAGE: yoink_pdfs ZIPNAME TARGET"
    echo "need zip name"
    return
  end
  if not set -q argv[2]
    echo "USAGE: yoink_pdfs ZIPNAME TARGET"
    echo "need target name"
    return
  end
  set --function zipname $argv[1]
  set --function target $argv[2]
  set --function dirname $(echo $zipname | sed "s/\.zip\$//g")

  mkdir $target
  unzip $zipname
  cd $dirname
  find -iname "*.pdf" -exec mv -t "../$target" {} +
  cd ..
  rm -rf $dirname $zipname
end
