#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon --no-align --tuples-only -c"

echo -e "\n~~~~~ MY SALON ~~~~~\n"
echo "Welcome! Here are our services:"

while true
do
  $PSQL "SELECT service_id, name FROM services ORDER BY service_id" |
  while IFS="|" read -r SERVICE_ID SERVICE_NAME
  do
    echo "$SERVICE_ID) $SERVICE_NAME"
  done

  echo -e "\nWhich service would you like?"
  read SERVICE_ID_SELECTED

  SERVICE_NAME=""

  if [[ $SERVICE_ID_SELECTED =~ ^[0-9]+$ ]]
  then
    SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id::text = '$SERVICE_ID_SELECTED'")
  fi

  if [[ -n $SERVICE_NAME ]]
  then
    break
  fi

  echo -e "\nI could not find that service. Please choose from this list:"
done


echo -e "\nWhat's your phone number?"
read CUSTOMER_PHONE

CUSTOMER_PHONE_SQL=${CUSTOMER_PHONE//\'/\'\'}

CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE_SQL'")

if [[ -z $CUSTOMER_NAME ]]
then
  echo -e "\nI don't have a record for that phone number. What's your name?"
  read CUSTOMER_NAME

  CUSTOMER_NAME_SQL=${CUSTOMER_NAME//\'/\'\'}

  $PSQL "INSERT INTO customers (phone, name) VALUES ('$CUSTOMER_PHONE_SQL', '$CUSTOMER_NAME_SQL')" > /dev/null
fi

CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE_SQL'")

echo -e "\nWhat time would you like your $SERVICE_NAME?"
read SERVICE_TIME

SERVICE_TIME_SQL=${SERVICE_TIME//\'/\'\'}

if $PSQL "INSERT INTO appointments (customer_id, service_id, time) VALUES ($CUSTOMER_ID, '$SERVICE_ID_SELECTED', '$SERVICE_TIME_SQL')" > /dev/null
then
  echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
fi

