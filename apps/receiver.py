import os
import time
from azure.identity import DefaultAzureCredential
from azure.servicebus import ServiceBusClient

HOST_NAME  = os.getenv('HOST_NAME')
QUEUE_NAME = os.getenv('QUEUE_NAME')

credential = DefaultAzureCredential()

servicebus_client = ServiceBusClient(HOST_NAME, credential)

with servicebus_client:
    receiver = servicebus_client.get_queue_receiver(queue_name=QUEUE_NAME)
    with receiver:
        for msg in receiver:
            print("Message Received: " + str(msg))
            receiver.complete_message(msg)
            time.sleep(0.1)