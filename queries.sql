-- (1) List all the pages of chapter 130 of comic Kubo Won't Let Me Be Invisible translated by MangaPlus group
select Comic.comicName 'Comic name', Chapter.chapterNumber 'Chapter number', Chapter.chapterName 'Chapter Name', Page.pageNumber 'Page number', Page.pageLink 'Page link'
from ((Comic
inner join Chapter on (Comic.comicName = 'Kubo Won''t Let Me Be Invisible' and Comic.comicID = Chapter.fk_comicID))
inner join TranslationGroup on TranslationGroup.groupName = 'MangaPlus' and Chapter.fk_translationGroupID = TranslationGroup.translationGroupID)
inner join Page on (Page.fk_chapterID = Chapter.chapterID)
order by pageNumber asc;

-- (2) List all the comics that has the average rating from 4 to 5 and of genre 'Romance', 'Slice of life' and 'Comedy'
with FilterComicRate as (SELECT Comic.comicName comicName, avg(ComicInLibrary.comicRating) avgRate, Comic.genre genre
from (Comic
inner join ComicInLibrary on Comic.comicID = ComicInLibrary.fk_comicID)
where Comic.genre in ('Romance', 'Slice of life', 'Comedy')
group by Comic.comicID, Comic.comicName, Comic.genre)

select comicName 'Comic Name', avgRate 'Average rate', genre 'Genre' 
from FilterComicRate 
where avgRate >= 4 and avgRate <= 5
order by avgRate;

-- (3) List the number of comics with each status in all of existed libraries
select Library.libraryName "Library name",
sum(case
    when ComicInLibrary.userStatus = 'Unfollow' then 1
    else 0
end) "Unfollow",
sum(case
    when ComicInLibrary.userStatus = 'Reading' then 1
    else 0
end) "Reading",
sum(case
    when ComicInLibrary.userStatus = 'Completed' then 1
    else 0
end) "Completed",
sum(case
    when ComicInLibrary.userStatus = 'On-Hold' then 1
    else 0
end) "On-Hold",
sum(case
    when ComicInLibrary.userStatus = 'Dropped' then 1
    else 0
end) "Dropped",
sum(case
    when ComicInLibrary.userStatus = 'Plan to read' then 1
    else 0
end) "Plan to read"
from Library
inner join ComicInLibrary on ComicInLibrary.fk_libraryID = Library.libraryID
group by Library.libraryID, Library.libraryName;

-- (4) List all the username whose email ending is @gmail.com along with their saved comics.
select User.username "Username", User.email "Email", group_concat(Comic.comicName, '; ') "Saved comics"
from User
inner join UserWithLibrary on User.userID = UserWithLibrary.fk_userID
inner join Library on Library.libraryID = UserWithLibrary.fk_libraryID
inner join ComicInLibrary on Library.libraryID = ComicInLibrary.fk_libraryID
inner join Comic on Comic.comicID = ComicInLibrary.fk_comicID
where substring(User.email, instr(User.email, '@'), 10) = '@gmail.com'
group by User.userID;

-- (5)	Show the users donated in the range of more than 10€ after added any comic within a month and with user status “Reading” or “Completed”.
select User.username "Username", Donation.amount "Amount donated", ComicInLibrary.dateAdded "Date added", Donation.dateDonate "Date donated"
from User
inner join Donation on User.userID = Donation.fk_userID
inner join UserWithLibrary on User.userID = UserWithLibrary.fk_userID
inner join ComicInLibrary on UserWithLibrary.fk_libraryID = ComicInLibrary.fk_libraryID
where (ComicInLibrary.userStatus = 'Reading' or ComicInLibrary.userStatus = 'Completed')
and Donation.amount >= 10
and (
    (date(substring(Donation.dateDonate, 7, 4) || '-' || substring(Donation.dateDonate, 4, 2) || '-' || substring(Donation.dateDonate, 1, 2))
    >=
    date(substring(ComicInLibrary.dateAdded, 7, 4) || '-' || substring(ComicInLibrary.dateAdded, 4, 2) || '-' || substring(ComicInLibrary.dateAdded, 1, 2)))
    and
    (date(substring(Donation.dateDonate, 7, 4) || '-' || substring(Donation.dateDonate, 4, 2) || '-' || substring(Donation.dateDonate, 1, 2))
    <=
    date(substring(ComicInLibrary.dateAdded, 7, 4) || '-' || substring(ComicInLibrary.dateAdded, 4, 2) || '-' || substring(ComicInLibrary.dateAdded, 1, 2), '+1 month'))
)
order by Donation.amount;

-- (6)	Show the number of times a genre of a comic is saved to a user’s library.
select
sum(case
    when Comic.genre = 'Comedy' then 1
    else 0
end) "Comedy",
sum(case
    when Comic.genre = 'Romance' then 1
    else 0
end) "Romance",
sum(case
    when Comic.genre = 'Historical' then 1
    else 0
end) "Historical",
sum(case
    when Comic.genre = 'Slice of life' then 1
    else 0
end) "Slice of life",
sum(case
    when Comic.genre = 'Western' then 1
    else 0
end) "Western"
from ComicInLibrary
inner join Comic on Comic.comicID = ComicInLibrary.fk_comicID;