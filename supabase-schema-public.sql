-- Supabase Database Schema for Public Flashcards App (No Authentication)
-- Execute these commands in your Supabase SQL Editor

-- Create flashcards table (public access)
CREATE TABLE public.flashcards (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  front TEXT NOT NULL,
  back TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Create updated_at trigger function
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = timezone('utc'::text, now());
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger for updated_at
CREATE TRIGGER on_flashcards_updated
  BEFORE UPDATE ON public.flashcards
  FOR EACH ROW EXECUTE PROCEDURE public.handle_updated_at();

-- Enable Row Level Security (RLS) but allow public access
ALTER TABLE public.flashcards ENABLE ROW LEVEL SECURITY;

-- Create policies for public access
-- Anyone can view flashcards
CREATE POLICY "Anyone can view flashcards" ON public.flashcards
  FOR SELECT USING (true);

-- Anyone can insert flashcards
CREATE POLICY "Anyone can insert flashcards" ON public.flashcards
  FOR INSERT WITH CHECK (true);

-- Anyone can update flashcards
CREATE POLICY "Anyone can update flashcards" ON public.flashcards
  FOR UPDATE USING (true);

-- Anyone can delete flashcards
CREATE POLICY "Anyone can delete flashcards" ON public.flashcards
  FOR DELETE USING (true);

-- Create index for better performance
CREATE INDEX flashcards_created_at_idx ON public.flashcards(created_at DESC);
