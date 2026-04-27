x=0
i="y"
while [ "$i" == "y" ];
do
read -p "enter first number:" a
read -p "enter second number:" b
echo "1. addition"
echo "2. substraction"
echo "3. multiplication"
echo "4. division"
read -p "enter your choice:" c
case $c in
1)
  x=$((a+b))
  echo "sum:" $x
  ;;
2) 
  x=$((a-b))
  echo "Difference:" $x
  ;;
3) 
  x=$((a*b))
  echo "multiplication:" $x
  ;;
4) 
  x=$(echo "scale=2; $a/$b" | bc)
  echo "Division:" $x
  ;;
*) 
  echo "invalid option"
  ;;
esac
echo "Do you want to continue: [y/n]"
read i
if [ "$i" != "y" ];
then
exit 0
fi
done

