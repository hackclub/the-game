export interface DbAnnouncement {
  id: number;
  title: string;
  content: string;
}

export interface Announcement {
  author_name: string;
  author_avatar_url: string;
  content: string;
  timestamp: string;
  permalink: string;
}
