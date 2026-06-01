ARG target_base_image
FROM ${target_base_image}

COPY --from=libcrs . /opt/libCRS
RUN /opt/libCRS/install.sh

COPY src/compile_target /usr/local/bin/compile_target
CMD ["compile_target"]