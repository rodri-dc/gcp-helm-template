#!/bin/bash

set -e

read -p "Name of your file: " FILE
read -p "Which environment? [demo][dev][prod]: " ENV
read -p "Which namespace? [default][demo][test]: " NS
read -p "Do you need to install/upgrade/delete?: " COMMAND

PROJPATH=$PWD/$FILE

case $COMMAND in
  "install")
    helm $COMMAND $FILE $PROJPATH -f $PROJPATH/values.yaml -f $PROJPATH/values-$FILE-$ENV.yaml -n $NS ;;
  "upgrade")
    helm $COMMAND $FILE $PROJPATH -f $PROJPATH/values.yaml -f $PROJPATH/values-$FILE-$ENV.yaml -n $NS ;;
  "delete" | "del" | "uninstall" | "un")
    helm $COMMAND $FILE -n $NS ;;
  *)
    echo "typo in your $COMMAND, command not found"
esac