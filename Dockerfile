# Base image menggunakan nginx alpine (ringan)
FROM nginx:alpine

# Install sed untuk mengganti placeholder (sudah tersedia di alpine)
# Tidak perlu install tambahan

# Menentukan argument untuk data organisasi
ARG ORG_NAME
ARG ORG_TAGLINE
ARG ORG_MISSION
ARG ORG_VISION
ARG ORG_FOUNDED
ARG ORG_MEMBERS
ARG ORG_DIVISION
ARG ORG_EMAIL
ARG ORG_LOCATION

# Menyalin file HTML dan CSS ke dalam container
COPY html/ /usr/share/nginx/html/

# Mengganti semua placeholder dengan data organisasi menggunakan sed
RUN sed -i \
    -e "s|ORG_NAME_PLACEHOLDER|${ORG_NAME}|g" \
    -e "s|ORG_TAGLINE_PLACEHOLDER|${ORG_TAGLINE}|g" \
    -e "s|ORG_MISSION_PLACEHOLDER|${ORG_MISSION}|g" \
    -e "s|ORG_VISION_PLACEHOLDER|${ORG_VISION}|g" \
    -e "s|ORG_FOUNDED_PLACEHOLDER|${ORG_FOUNDED}|g" \
    -e "s|ORG_MEMBERS_PLACEHOLDER|${ORG_MEMBERS}|g" \
    -e "s|ORG_DIVISION_PLACEHOLDER|${ORG_DIVISION}|g" \
    -e "s|ORG_EMAIL_PLACEHOLDER|${ORG_EMAIL}|g" \
    -e "s|ORG_LOCATION_PLACEHOLDER|${ORG_LOCATION}|g" \
    /usr/share/nginx/html/index.html

# Menambahkan metadata image dengan LABEL
LABEL org.name="${ORG_NAME}"
LABEL org.founded="${ORG_FOUNDED}"
LABEL maintainer="${ORG_EMAIL}"

# Expose port 80 (default nginx)
EXPOSE 80

# Nginx akan berjalan secara default
