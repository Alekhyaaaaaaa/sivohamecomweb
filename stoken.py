from itsdangerous import URLSafeTimedSerializer
salt='otpverify'
def entoken(data):
    serializer=URLSafeTimedSerializer('akhynaidu')
    return serializer.dumps(data,salt=salt)
def detoken(data):
    serializer=URLSafeTimedSerializer('akhynaidu')
    return serializer.loads(data,salt=salt)