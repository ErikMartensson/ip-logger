FROM busybox:musl AS busybox

FROM scratch
COPY --from=busybox /bin/busybox /bin/busybox
COPY ip-logger.sh /ip-logger.sh

# Create symlinks for the commands we need
RUN ["/bin/busybox", "--install", "-s", "/bin"]

CMD ["/bin/sh", "/ip-logger.sh"]
