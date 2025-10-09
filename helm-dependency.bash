#!/bin/bash

set -e

read -p "Name of your file: " FILE

cd $FILE/

helm dependency build