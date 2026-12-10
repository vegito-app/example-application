FROM robotframework

RUN mkdir -p /home/debian/tests/output /home/debian/tests/robot /home/debian/bin

WORKDIR /home/debian/tests

COPY robot/ tests/robot

CMD ["robot", "--outputdir", "output", "robot"]