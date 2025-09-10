import Fastify from 'fastify';
import fastifyStatic from '@fastify/static';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const fastify = Fastify({ logger: true });

// Serve HLS files
fastify.register(fastifyStatic, {
  root: path.join(__dirname, 'hls'),
  prefix: '/hls/',
  decorateReply: false
});

// Serve the main page
fastify.register(fastifyStatic, {
  root: path.join(__dirname, 'public'),
  prefix: '/',
  decorateReply: false
});

fastify.listen({ port: 6767, host: '0.0.0.0' }, err => {
  if (err) {
    fastify.log.error(err);
    process.exit(1);
  }
  fastify.log.info('Server running on http://0.0.0.0:6767');
});
