-- CreateEnum
CREATE TYPE "song_status" AS ENUM ('IDEA', 'WRITING', 'RECORDING', 'FINISHED');

-- CreateEnum
CREATE TYPE "song_language" AS ENUM ('LO', 'EN', 'TH', 'HMN', 'OTHER');

-- CreateEnum
CREATE TYPE "listening_status" AS ENUM ('PLAYING', 'PAUSED', 'COMPLETED', 'SKIPPED', 'STOPPED');

-- CreateEnum
CREATE TYPE "audio_kind" AS ENUM ('DEMO', 'RECORDING', 'MASTER', 'INSTRUMENTAL');

-- AlterTable
ALTER TABLE "recurring_expense_logs" ADD COLUMN     "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;

-- CreateTable
CREATE TABLE "songs" (
    "id" TEXT NOT NULL,
    "user_id" INTEGER NOT NULL,
    "title" TEXT NOT NULL,
    "language" "song_language" NOT NULL DEFAULT 'LO',
    "status" "song_status" NOT NULL DEFAULT 'IDEA',
    "genre" TEXT,
    "mood" "mood_type",
    "bpm" INTEGER,
    "music_key" TEXT,
    "description" TEXT,
    "cover_url" TEXT,
    "is_favorite" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "songs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "song_versions" (
    "id" TEXT NOT NULL,
    "song_id" TEXT NOT NULL,
    "version_number" INTEGER NOT NULL,
    "lyrics" TEXT NOT NULL,
    "note" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "song_versions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "song_audios" (
    "id" TEXT NOT NULL,
    "user_id" INTEGER NOT NULL,
    "song_id" TEXT NOT NULL,
    "version_id" TEXT,
    "kind" "audio_kind" NOT NULL DEFAULT 'DEMO',
    "title" TEXT,
    "file_name" TEXT NOT NULL,
    "storage_key" TEXT NOT NULL,
    "mime_type" TEXT NOT NULL,
    "size_bytes" BIGINT NOT NULL,
    "duration_seconds" INTEGER,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "song_audios_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "playlists" (
    "id" TEXT NOT NULL,
    "user_id" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "playlists_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "playlist_items" (
    "id" TEXT NOT NULL,
    "playlist_id" TEXT NOT NULL,
    "audio_id" TEXT NOT NULL,
    "position" INTEGER NOT NULL,
    "added_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "playlist_items_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "journal_songs" (
    "journal_id" INTEGER NOT NULL,
    "song_id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "journal_songs_pkey" PRIMARY KEY ("journal_id","song_id")
);

-- CreateTable
CREATE TABLE "listening_histories" (
    "id" SERIAL NOT NULL,
    "user_id" INTEGER NOT NULL,
    "song_id" TEXT NOT NULL,
    "status" "listening_status" NOT NULL DEFAULT 'PLAYING',
    "started_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ended_at" TIMESTAMP(3),
    "last_position" INTEGER NOT NULL DEFAULT 0,
    "duration" INTEGER NOT NULL DEFAULT 0,
    "completion_rate" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "source" TEXT,
    "source_id" TEXT,
    "device" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "listening_histories_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "songs_user_id_status_idx" ON "songs"("user_id", "status");

-- CreateIndex
CREATE INDEX "songs_user_id_updated_at_idx" ON "songs"("user_id", "updated_at");

-- CreateIndex
CREATE UNIQUE INDEX "song_versions_song_id_version_number_key" ON "song_versions"("song_id", "version_number");

-- CreateIndex
CREATE UNIQUE INDEX "song_audios_storage_key_key" ON "song_audios"("storage_key");

-- CreateIndex
CREATE INDEX "song_audios_song_id_idx" ON "song_audios"("song_id");

-- CreateIndex
CREATE INDEX "song_audios_user_id_created_at_idx" ON "song_audios"("user_id", "created_at");

-- CreateIndex
CREATE UNIQUE INDEX "playlists_user_id_name_key" ON "playlists"("user_id", "name");

-- CreateIndex
CREATE INDEX "playlist_items_playlist_id_position_idx" ON "playlist_items"("playlist_id", "position");

-- CreateIndex
CREATE UNIQUE INDEX "playlist_items_playlist_id_audio_id_key" ON "playlist_items"("playlist_id", "audio_id");

-- CreateIndex
CREATE INDEX "journal_songs_song_id_idx" ON "journal_songs"("song_id");

-- CreateIndex
CREATE INDEX "listening_histories_user_id_started_at_idx" ON "listening_histories"("user_id", "started_at");

-- CreateIndex
CREATE INDEX "listening_histories_song_id_started_at_idx" ON "listening_histories"("song_id", "started_at");

-- CreateIndex
CREATE INDEX "listening_histories_status_idx" ON "listening_histories"("status");

-- AddForeignKey
ALTER TABLE "songs" ADD CONSTRAINT "songs_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "song_versions" ADD CONSTRAINT "song_versions_song_id_fkey" FOREIGN KEY ("song_id") REFERENCES "songs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "song_audios" ADD CONSTRAINT "song_audios_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "song_audios" ADD CONSTRAINT "song_audios_song_id_fkey" FOREIGN KEY ("song_id") REFERENCES "songs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "song_audios" ADD CONSTRAINT "song_audios_version_id_fkey" FOREIGN KEY ("version_id") REFERENCES "song_versions"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "playlists" ADD CONSTRAINT "playlists_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "playlist_items" ADD CONSTRAINT "playlist_items_playlist_id_fkey" FOREIGN KEY ("playlist_id") REFERENCES "playlists"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "playlist_items" ADD CONSTRAINT "playlist_items_audio_id_fkey" FOREIGN KEY ("audio_id") REFERENCES "song_audios"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "journal_songs" ADD CONSTRAINT "journal_songs_journal_id_fkey" FOREIGN KEY ("journal_id") REFERENCES "daily_journals"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "journal_songs" ADD CONSTRAINT "journal_songs_song_id_fkey" FOREIGN KEY ("song_id") REFERENCES "songs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "listening_histories" ADD CONSTRAINT "listening_histories_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "listening_histories" ADD CONSTRAINT "listening_histories_song_id_fkey" FOREIGN KEY ("song_id") REFERENCES "songs"("id") ON DELETE CASCADE ON UPDATE CASCADE;
