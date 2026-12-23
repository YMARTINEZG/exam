FROM node:20-alpine
WORKDIR /usr/src/app
# Install dependencies first
COPY package*.json ./
RUN npm ci --only=production
# Copy app code
COPY app.js ./
ENV PORT=3000
ENV EXAM_NAME=IT 
ENV EXAM_SCORE=C
ENV EXAM_GRETTING=Bad
EXPOSE ${PORT}
CMD ["npm", "start"]
