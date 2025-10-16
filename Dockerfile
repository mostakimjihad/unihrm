# =====================================
# Odoo 17 Developer Mode Dockerfile
# =====================================
FROM odoo:18.0

LABEL maintainer="Venom <venom@example.com>"

# Switch to root for installing additional tools
USER root

# Install extra useful packages
# RUN apt-get update && apt-get install -y --no-install-recommends \
#     git \
#     vim \
#     nano \
#     build-essential \
#     python3-dev \
#     libpq-dev \
#     && rm -rf /var/lib/apt/lists/*

# Create working directory
WORKDIR /usr/src/odoo

# Copy configuration file
COPY ./odoo.conf /etc/odoo/odoo.conf
RUN chown odoo:odoo /etc/odoo/odoo.conf

RUN apt-get update && apt-get install -y --no-install-recommends \
    fonts-dejavu-core \
    gsfonts \
    && rm -rf /var/lib/apt/lists/*

COPY ./requirements.txt /tmp/requirements.txt
RUN pip3 install --no-cache-dir --break-system-packages -r /tmp/requirements.txt && rm /tmp/requirements.txt

# Change permissions for mounted addons
RUN mkdir -p /mnt/extra-addons && chown -R odoo:odoo /mnt/extra-addons

# Expose Odoo ports
EXPOSE 8069 8071 8072

# Switch back to odoo user
USER odoo

# Start Odoo in dev mode with autoreload enabled
ENTRYPOINT ["/entrypoint.sh"]
CMD ["odoo", "--dev=all"]
