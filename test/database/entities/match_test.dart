import 'package:clock/clock.dart';
import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tallee/data/db/database.dart';
import 'package:tallee/data/models/models.dart';

void main() {
  late AppDatabase database;
  late Player testPlayer1;
  late Player testPlayer2;
  late Player testPlayer3;
  late Player testPlayer4;
  late Player testPlayer5;
  late Group testGroup1;
  late Group testGroup2;
  late Game testGame;
  late Match testMatch1;
  late Match testMatch2;
  late Match testMatchOnlyPlayers;
  late Match testMatchOnlyGroup;
  final fixedDate = DateTime(2025, 19, 11, 00, 11, 23);
  final fakeClock = Clock(() => fixedDate);

  setUp(() async {
    database = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        // Recommended for widget tests to avoid test errors.
        closeStreamsSynchronously: true,
      ),
    );

    withClock(fakeClock, () {
      testPlayer1 = Player(name: 'Alice');
      testPlayer2 = Player(name: 'Bob');
      testPlayer3 = Player(name: 'Charlie');
      testPlayer4 = Player(name: 'Diana');
      testPlayer5 = Player(name: 'Eve');
      testGroup1 = Group(
        name: 'Test Group 1',
        description: '',
        members: [testPlayer1, testPlayer2, testPlayer3],
      );
      testGroup2 = Group(
        name: 'Test Group 2',
        description: '',
        members: [testPlayer4, testPlayer5],
      );
      testGame = Game(
        name: 'Test Game',
        ruleset: Ruleset.winner,
        description: 'A test game',
        color: AppColor.blue,
      );
      testMatch1 = Match(
        name: 'First Test Match',
        game: testGame,
        group: testGroup1,
        players: [...testGroup1.members, testPlayer4, testPlayer5],
        scores: {testPlayer4.id: ScoreEntry(score: 1)},
      );
      testMatch2 = Match(
        name: 'Second Test Match',
        game: testGame,
        group: testGroup2,
        players: [...testGroup2.members, testPlayer1, testPlayer2, testPlayer3],
      );
      testMatchOnlyPlayers = Match(
        name: 'Test Match with Players',
        game: testGame,
        players: [testPlayer1, testPlayer2, testPlayer3],
      );
      testMatchOnlyGroup = Match(
        name: 'Test Match with Group',
        game: testGame,
        group: testGroup2,
        players: testGroup2.members,
      );
    });
    await database.playerDao.addPlayersAsList(
      players: [
        testPlayer1,
        testPlayer2,
        testPlayer3,
        testPlayer4,
        testPlayer5,
      ],
    );
    await database.groupDao.addGroupsAsList(groups: [testGroup1, testGroup2]);
    await database.gameDao.addGame(game: testGame);
  });
  tearDown(() async {
    await database.close();
  });

  group('Match Tests', () {
    group('CREATE', () {
      test('Adding and fetching single match works correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);

        final result = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
        );

        expect(result.id, testMatch1.id);
        expect(result.name, testMatch1.name);
        expect(result.createdAt, testMatch1.createdAt);

        if (result.group != null) {
          expect(result.group!.members.length, testGroup1.members.length);

          for (int i = 0; i < testGroup1.members.length; i++) {
            expect(result.group!.members[i].id, testGroup1.members[i].id);
            expect(result.group!.members[i].name, testGroup1.members[i].name);
          }
        } else {
          fail('Group is null');
        }
        expect(result.players.length, testMatch1.players.length);

        final testPlayers = {
          for (final player in result.players) player.id: player,
        };

        for (final player in result.players) {
          final testPlayer = testPlayers[player.id];
          expect(testPlayer, isNotNull);
          expect(player.name, testPlayer!.name);
          expect(player.createdAt, testPlayer.createdAt);
          expect(player.nameCount, testPlayer.nameCount);
          expect(player.description, testPlayer.description);
        }
      });

      test('Adding and fetching multiple matches works correctly', () async {
        await database.matchDao.addMatchesAsList(
          matches: [
            testMatch1,
            testMatch2,
            testMatchOnlyGroup,
            testMatchOnlyPlayers,
          ],
        );

        final allMatches = await database.matchDao.getAllMatches();
        expect(allMatches.length, 4);

        final testMatches = {
          testMatch1.id: testMatch1,
          testMatch2.id: testMatch2,
          testMatchOnlyGroup.id: testMatchOnlyGroup,
          testMatchOnlyPlayers.id: testMatchOnlyPlayers,
        };

        for (final match in allMatches) {
          final testMatch = testMatches[match.id]!;

          // Match-Checks
          expect(match.id, testMatch.id);
          expect(match.name, testMatch.name);
          expect(match.createdAt, testMatch.createdAt);

          // Group-Checks
          if (testMatch.group != null) {
            expect(match.group!.id, testMatch.group!.id);
            expect(match.group!.name, testMatch.group!.name);
            expect(match.group!.createdAt, testMatch.group!.createdAt);

            // Group Members-Checks
            expect(
              match.group!.members.length,
              testMatch.group!.members.length,
            );
            for (int i = 0; i < testMatch.group!.members.length; i++) {
              expect(
                match.group!.members[i].id,
                testMatch.group!.members[i].id,
              );
              expect(
                match.group!.members[i].name,
                testMatch.group!.members[i].name,
              );
              expect(
                match.group!.members[i].createdAt,
                testMatch.group!.members[i].createdAt,
              );
            }
          } else {
            expect(match.group, null);
          }

          // Players-Checks
          expect(match.players.length, testMatch.players.length);
          final testPlayers = {
            for (final player in match.players) player.id: player,
          };

          for (final player in match.players) {
            final testPlayer = testPlayers[player.id];
            expect(testPlayer, isNotNull);
            expect(player.name, testPlayer!.name);
            expect(player.createdAt, testPlayer.createdAt);
            expect(player.nameCount, testPlayer.nameCount);
            expect(player.description, testPlayer.description);
          }
        }
      });

      test('getMatchById() contains deleted player correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);

        // Delete one player from the match (soft delete)
        await database.playerDao.deletePlayer(player: testPlayer4);
        var match = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
        );

        expect(match.players.length, testMatch1.players.length - 1);
        expect(match.players.any((p) => p.id == testPlayer4.id), isFalse);

        match = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
          includeDeletedPlayer: true,
        );
        expect(match.players.length, testMatch1.players.length);
        expect(match.players.any((p) => p.id == testPlayer4.id), isTrue);
      });

      test('getAllMatches() contains deleted player correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);

        // Delete one player from the match (soft delete)
        await database.playerDao.deletePlayer(player: testPlayer4);
        var allMatches = await database.matchDao.getAllMatches();
        expect(allMatches.length, 1);
        var match = allMatches.first;
        expect(match.players.length, testMatch1.players.length - 1);
        expect(match.players.any((p) => p.id == testPlayer4.id), isFalse);

        allMatches = await database.matchDao.getAllMatches(
          includeDeletedPlayer: true,
        );
        expect(allMatches.length, 1);
        match = allMatches.first;
        expect(match.players.length, testMatch1.players.length);
        expect(match.players.any((p) => p.id == testPlayer4.id), isTrue);
      });

      test('addMatch() ignores duplicate games', () async {
        var added = await database.matchDao.addMatch(match: testMatch1);
        expect(added, isTrue);

        added = await database.matchDao.addMatch(match: testMatch1);
        expect(added, isFalse);

        final matchCount = await database.matchDao.getMatchCount();
        expect(matchCount, 1);
      });

      test('addMatchesAsList() returns isFalse for empty list', () async {
        final added = await database.matchDao.addMatchesAsList(matches: []);
        expect(added, isFalse);
      });

      test('addMatchesAsList() ignores duplicate games', () async {
        final added = await database.matchDao.addMatchesAsList(
          matches: [testMatch1, testMatch2, testMatch1],
        );
        expect(added, isTrue);

        final matchCount = await database.matchDao.getMatchCount();
        expect(matchCount, 2);
      });
    });

    group('READ', () {
      test('matchExists() works correctly', () async {
        var matchExists = await database.matchDao.matchExists(
          matchId: testMatch1.id,
        );
        expect(matchExists, isFalse);

        await database.matchDao.addMatch(match: testMatch1);

        matchExists = await database.matchDao.matchExists(
          matchId: testMatch1.id,
        );
        expect(matchExists, isTrue);
      });

      test('getMatchesByGroup() works correctly', () async {
        var matches = await database.matchDao.getMatchesByGroup(
          groupId: 'non-existing-id',
        );

        expect(matches, isEmpty);

        await database.matchDao.addMatch(match: testMatch1);
        matches = await database.matchDao.getMatchesByGroup(
          groupId: testGroup1.id,
        );
        expect(matches, isNotEmpty);

        final match = matches.first;
        expect(match.id, testMatch1.id);
        expect(match.group, isNotNull);
        expect(match.group!.id, testGroup1.id);
      });

      test('getMatchesByGame() works correctly', () async {
        var matches = await database.matchDao.getMatchesByGame(
          gameId: 'non-existing-id',
        );
        expect(matches, isEmpty);

        await database.matchDao.addMatch(match: testMatch1);
        await database.matchDao.addMatch(match: testMatch2);

        matches = await database.matchDao.getMatchesByGame(gameId: testGame.id);

        expect(matches, hasLength(2));
        expect(
          matches.map((match) => match.id),
          unorderedEquals([testMatch1.id, testMatch2.id]),
        );

        for (final match in matches) {
          expect(match.game.id, testGame.id);
        }
      });

      test(
        'getMatchesByGame() only returns matches of the given game',
        () async {
          final otherGame = Game(name: 'Other Game', ruleset: Ruleset.winner);
          await database.gameDao.addGame(game: otherGame);

          final otherGameMatch = Match(
            name: 'Other Game Match',
            game: otherGame,
            players: [testPlayer1],
          );

          await database.matchDao.addMatch(match: testMatch1);
          await database.matchDao.addMatch(match: otherGameMatch);

          final matches = await database.matchDao.getMatchesByGame(
            gameId: testGame.id,
          );

          expect(matches, hasLength(1));
          expect(matches.single.id, testMatch1.id);
          expect(matches.single.game.id, testGame.id);
        },
      );

      test('getMatchesByGame() orders matches newest first', () async {
        final olderMatch = Match(
          name: 'Older Match',
          game: testGame,
          players: [testPlayer1],
          createdAt: DateTime(2025),
        );
        final newerMatch = Match(
          name: 'Newer Match',
          game: testGame,
          players: [testPlayer1],
          createdAt: DateTime(2026),
        );

        await database.matchDao.addMatch(match: newerMatch);
        await database.matchDao.addMatch(match: olderMatch);

        final matches = await database.matchDao.getMatchesByGame(
          gameId: testGame.id,
        );

        expect(matches.map((match) => match.id).toList(), [
          newerMatch.id,
          olderMatch.id,
        ]);
      });

      test(
        'getMatchesByGame() returns empty list for game without matches',
        () async {
          await database.gameDao.addGame(game: testGame);

          final matches = await database.matchDao.getMatchesByGame(
            gameId: testGame.id,
          );

          expect(matches, isEmpty);
        },
      );

      test('getMatchesByPlayer() works correctly', () async {
        await database.matchDao.addMatchesAsList(
          matches: [testMatch1, testMatch2],
        );

        final matches = await database.matchDao.getMatchesByPlayer(
          playerId: testPlayer1.id,
        );

        expect(matches, hasLength(2));
        final matchIds = matches.map((m) => m.id).toSet();
        expect(matchIds, containsAll({testMatch1.id, testMatch2.id}));
        expect(
          matches.every((m) => m.players.any((p) => p.id == testPlayer1.id)),
          isTrue,
        );
      });

      test(
        'getMatchesByPlayer() returns empty list for non-existent player',
        () async {
          final matches = await database.matchDao.getMatchesByPlayer(
            playerId: 'non-existing-player-id',
          );

          expect(matches, isEmpty);
        },
      );

      test('getMatchCount() works correctly', () async {
        var count = await database.matchDao.getMatchCount();
        expect(count, 0);

        await database.matchDao.addMatch(match: testMatch1);

        count = await database.matchDao.getMatchCount();
        expect(count, 1);

        await database.matchDao.addMatch(match: testMatch2);

        count = await database.matchDao.getMatchCount();
        expect(count, 2);

        await database.matchDao.deleteMatch(matchId: testMatch1.id);

        count = await database.matchDao.getMatchCount();
        expect(count, 1);

        await database.matchDao.deleteMatch(matchId: testMatch2.id);

        count = await database.matchDao.getMatchCount();
        expect(count, 0);
      });

      test('getMatchCountByGame() works correctly', () async {
        var count = await database.matchDao.getMatchCountByGame(
          gameId: testGame.id,
        );
        expect(count, 0);

        await database.matchDao.addMatch(match: testMatch1);
        count = await database.matchDao.getMatchCountByGame(
          gameId: testGame.id,
        );
        expect(count, 1);

        await database.matchDao.addMatch(match: testMatch2);
        count = await database.matchDao.getMatchCountByGame(
          gameId: testGame.id,
        );
        expect(count, 2);

        await database.matchDao.deleteMatch(matchId: testMatch1.id);
        count = await database.matchDao.getMatchCountByGame(
          gameId: testGame.id,
        );
        expect(count, 1);

        await database.matchDao.deleteMatch(matchId: testMatch2.id);
        count = await database.matchDao.getMatchCountByGame(
          gameId: testGame.id,
        );
        expect(count, 0);
      });

      test('getMatchCountByGame() returns 0 for non-existent game', () async {
        final count = await database.matchDao.getMatchCountByGame(
          gameId: 'non-existent-game-id',
        );
        expect(count, 0);
      });
    });

    group('UPDATE', () {
      test('updateMatchName() works correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);

        const newName = 'New name';
        await database.matchDao.updateMatchName(
          matchId: testMatch1.id,
          name: newName,
        );

        final fetchedMatch = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
        );
        expect(fetchedMatch.name, newName);
      });

      test('updateMatchName() does nothing for non-existent match', () async {
        final updated = await database.matchDao.updateMatchName(
          matchId: 'non-existing-id',
          name: 'New Name',
        );
        expect(updated, isFalse);

        final allMatches = await database.matchDao.getAllMatches();
        expect(allMatches, isEmpty);
      });

      test('updateMatchGroup() works correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);
        await database.groupDao.addGroup(group: testGroup2);

        await database.matchDao.updateMatchGroup(
          matchId: testMatch1.id,
          groupId: testGroup2.id,
        );

        final fetchedMatch = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
        );
        expect(fetchedMatch.group?.id, testGroup2.id);
      });

      test('updateMatchGroup() does nothing for non-existent match', () async {
        final updated = await database.matchDao.updateMatchGroup(
          matchId: 'non-existing-id',
          groupId: 'group-id',
        );
        expect(updated, isFalse);

        final allMatches = await database.matchDao.getAllMatches();
        expect(allMatches, isEmpty);
      });

      test('removeMatchGroup() works correctly', () async {
        expect(testMatch1.group, isNotNull);
        await database.matchDao.addMatch(match: testMatch1);

        final removed = await database.matchDao.removeMatchGroup(
          matchId: testMatch1.id,
        );
        expect(removed, isTrue);

        final updatedMatch = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
        );
        expect(updatedMatch.group, null);
      });

      test(
        'removeMatchGroup() on match that already has no group still succeeds',
        () async {
          await database.matchDao.addMatch(match: testMatchOnlyPlayers);

          final removed = await database.matchDao.removeMatchGroup(
            matchId: testMatchOnlyPlayers.id,
          );
          expect(removed, isTrue);

          final updatedMatch = await database.matchDao.getMatchById(
            matchId: testMatchOnlyPlayers.id,
          );
          expect(updatedMatch.group, null);
        },
      );

      test(
        'removeMatchGroup() on non-existing match returns isFalse',
        () async {
          final removed = await database.matchDao.removeMatchGroup(
            matchId: 'non-existing-id',
          );
          expect(removed, isFalse);
        },
      );

      test('updateMatchNotes() works correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);

        const newName = 'New name';
        await database.matchDao.updateMatchName(
          matchId: testMatch1.id,
          name: newName,
        );

        final fetchedMatch = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
        );
        expect(fetchedMatch.name, newName);
      });

      test('updateMatchNotes() does nothing for non-existent game', () async {
        final updated = await database.matchDao.updateMatchNotes(
          matchId: 'non-existing-id',
          notes: 'New notes',
        );
        expect(updated, isFalse);

        final allMatches = await database.matchDao.getAllMatches();
        expect(allMatches, isEmpty);
      });

      test('updateMatchEndedAt() works correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);

        final DateTime newEndedAt = DateTime(2030, 1, 1, 12);
        await database.matchDao.updateMatchEndedAt(
          matchId: testMatch1.id,
          endedAt: newEndedAt,
        );

        final fetchedMatch = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
        );
        expect(fetchedMatch.endedAt, newEndedAt);
      });

      test('updateMatchEndedAt() does nothing for non-existent game', () async {
        final updated = await database.matchDao.updateMatchEndedAt(
          matchId: 'non-existing-id',
          endedAt: DateTime.now(),
        );
        expect(updated, isFalse);

        final allMatches = await database.matchDao.getAllMatches();
        expect(allMatches, isEmpty);
      });

      test('updateMatchCreatedAt() works correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);

        final DateTime newCreatedAt = DateTime(2020, 1, 1, 12);
        await database.matchDao.updateMatchCreatedAt(
          matchId: testMatch1.id,
          createdAt: newCreatedAt,
        );

        final fetchedMatch = await database.matchDao.getMatchById(
          matchId: testMatch1.id,
        );
        expect(fetchedMatch.createdAt, newCreatedAt);
      });

      test(
        'updateMatchCreatedAt() does nothing for non-existent match',
        () async {
          final updated = await database.matchDao.updateMatchCreatedAt(
            matchId: 'non-existing-id',
            createdAt: DateTime.now(),
          );
          expect(updated, isFalse);

          final allMatches = await database.matchDao.getAllMatches();
          expect(allMatches, isEmpty);
        },
      );
    });

    group('DELETE', () {
      test('deleteMatch() works correctly', () async {
        await database.matchDao.addMatch(match: testMatch1);

        var deleted = await database.matchDao.deleteMatch(
          matchId: testMatch1.id,
        );
        expect(deleted, isTrue);

        final matchExists = await database.matchDao.matchExists(
          matchId: testMatch1.id,
        );
        expect(matchExists, isFalse);

        deleted = await database.matchDao.deleteMatch(matchId: testMatch1.id);
        expect(deleted, isFalse);
      });

      test('deleteMatch() purges soft-deleted players', () async {
        await database.matchDao.addMatchesAsList(
          matches: [testMatch1, testMatch2],
        );

        final softDeleted = await database.playerDao.deletePlayer(
          player: testPlayer1,
        );
        expect(softDeleted, isTrue);

        var exists = await database.playerDao.playerExists(
          playerId: testPlayer1.id,
        );
        expect(exists, isTrue);

        await database.matchDao.deleteMatch(matchId: testMatch1.id);
        exists = await database.playerDao.playerExists(
          playerId: testPlayer1.id,
        );
        expect(exists, isTrue);

        await database.matchDao.deleteMatch(matchId: testMatch2.id);
        exists = await database.playerDao.playerExists(
          playerId: testPlayer1.id,
        );
        expect(exists, isFalse);
      });

      test('deleteAllMatches() works correctly', () async {
        await database.matchDao.addMatchesAsList(
          matches: [testMatch1, testMatch2, testMatchOnlyPlayers],
        );

        var count = await database.matchDao.getMatchCount();
        expect(count, 3);

        var deleted = await database.matchDao.deleteAllMatches();
        expect(deleted, isTrue);

        count = await database.matchDao.getMatchCount();
        expect(count, 0);

        deleted = await database.matchDao.deleteAllMatches();
        expect(deleted, isFalse);
      });

      test('deleteMatchesByGame() deletes all matches for a game', () async {
        await database.matchDao.addMatch(match: testMatch1);
        await database.matchDao.addMatch(match: testMatch2);

        var count = await database.matchDao.getMatchCountByGame(
          gameId: testGame.id,
        );
        expect(count, 2);

        final deletedCount = await database.matchDao.deleteMatchesByGame(
          gameId: testGame.id,
        );
        expect(deletedCount, 2);

        count = await database.matchDao.getMatchCountByGame(
          gameId: testGame.id,
        );
        expect(count, 0);

        final allMatches = await database.matchDao.getAllMatches();
        expect(allMatches, isEmpty);
      });

      test('deleteMatchesByGame() returns 0 for non-existent game', () async {
        final deletedCount = await database.matchDao.deleteMatchesByGame(
          gameId: 'non-existent-game-id',
        );
        expect(deletedCount, 0);
      });
    });

    group('roundCount and currentRound', () {
      test('roundCount and currentRound return 0 for empty scoresByRound', () {
        final match = Match(
          name: 'Empty Match',
          game: testGame,
          players: [testPlayer1],
          scoresByRound: {},
        );
        expect(match.roundCount, 0);
        expect(match.currentRound, 0);
      });

      test(
        'roundCount and currentRound calculate correctly with scoresByRound',
        () {
          final match = Match(
            name: 'Scored Match',
            game: testGame,
            players: [testPlayer1],
            scoresByRound: {
              testPlayer1.id: [
                ScoreEntry(roundNumber: 1, score: 10, change: 10),
                ScoreEntry(roundNumber: 2, score: 20, change: 10),
              ],
            },
          );
          expect(match.roundCount, 2);
          expect(match.currentRound, 3);
        },
      );
    });

    group('playersSortedByScore and teamsSortedByScore', () {
      Match matchWithScores(Map<Player, int?> scores) => Match(
        name: 'Sorted Match',
        game: testGame,
        players: scores.keys.toList().reversed.toList(),
        scoresByRound: {
          for (final e in scores.entries)
            if (e.value != null) e.key.id: [ScoreEntry(change: e.value)],
        },
      );

      test(
        'playersSortedByScore() sorts descending by score, then by name',
        () {
          final match = matchWithScores({
            testPlayer1: 1,
            testPlayer2: 5,
            testPlayer3: 1,
            testPlayer4: 3,
          });
          expect(match.playersSortedByScore(), [
            testPlayer2,
            testPlayer4,
            testPlayer1,
            testPlayer3,
          ]);
        },
      );

      test('playersSortedByScore() sorts ascending by score, then by name', () {
        final match = matchWithScores({
          testPlayer1: 1,
          testPlayer2: 5,
          testPlayer3: 1,
          testPlayer4: 3,
        });
        expect(match.playersSortedByScore(ascending: true), [
          testPlayer1,
          testPlayer3,
          testPlayer4,
          testPlayer2,
        ]);
      });

      test('playersSortedByScore() places players without score last', () {
        final match = matchWithScores({
          testPlayer1: null,
          testPlayer2: 0,
          testPlayer3: null,
        });
        expect(match.playersSortedByScore(ascending: true), [
          testPlayer2,
          testPlayer1,
          testPlayer3,
        ]);
        expect(match.playersSortedByScore(), [
          testPlayer2,
          testPlayer1,
          testPlayer3,
        ]);
      });

      test('playersSortedByScore() uses the latest round as score', () {
        final match = Match(
          name: 'Sorted Match',
          game: testGame,
          players: [testPlayer1, testPlayer2],
          scoresByRound: {
            testPlayer1.id: [
              ScoreEntry(roundNumber: 1, change: 10),
              ScoreEntry(roundNumber: 2, change: 1),
            ],
            testPlayer2.id: [ScoreEntry(roundNumber: 1, change: 5)],
          },
        );
        expect(match.playersSortedByScore(), [testPlayer2, testPlayer1]);
      });

      test('playersSortedByScore() does not modify match.players', () {
        final match = matchWithScores({testPlayer1: 1, testPlayer2: 5});
        final original = List.of(match.players);
        match.playersSortedByScore();
        expect(match.players, original);
      });

      test(
        'teamsSortedByScore() sorts by score, then by name, without score last',
        () {
          final teamA = Team(name: 'Team A', members: [testPlayer1], score: 2);
          final teamB = Team(name: 'team b', members: [testPlayer2], score: 7);
          final teamC = Team(name: 'Team C', members: [testPlayer3], score: 2);
          final teamD = Team(name: 'Team D', members: [testPlayer4]);
          final match = Match(
            name: 'Sorted Team Match',
            game: testGame,
            players: [testPlayer1, testPlayer2, testPlayer3, testPlayer4],
            isTeamMatch: true,
            teams: [teamD, teamC, teamB, teamA],
          );

          expect(match.teamsSortedByScore(), [teamB, teamA, teamC, teamD]);
          expect(match.teamsSortedByScore(ascending: true), [
            teamA,
            teamC,
            teamB,
            teamD,
          ]);
        },
      );
    });

    test(
      'lives match persists remaining lives and is not marked as a tie',
      () async {
        final livesGame = Game(name: 'Lives Game', ruleset: Ruleset.lives);
        final livesMatch = Match(
          name: 'Lives Match',
          game: livesGame,
          players: [testPlayer1, testPlayer2],
        );

        await database.gameDao.addGame(game: livesGame);
        await database.matchDao.addMatch(match: livesMatch);

        for (final player in livesMatch.players) {
          await database.scoreEntryDao.addScore(
            playerId: player.id,
            matchId: livesMatch.id,
            entry: ScoreEntry(change: 3),
          );
        }

        await database.scoreEntryDao.updateScore(
          playerId: testPlayer1.id,
          matchId: livesMatch.id,
          entry: ScoreEntry(change: 2),
        );
        await database.scoreEntryDao.updateScore(
          playerId: testPlayer2.id,
          matchId: livesMatch.id,
          entry: ScoreEntry(change: 1),
        );
        await database.matchDao.updateMatchEndedAt(
          matchId: livesMatch.id,
          endedAt: fixedDate,
        );

        final reloadedMatch = await database.matchDao.getMatchById(
          matchId: livesMatch.id,
        );

        expect(reloadedMatch.scores[testPlayer1.id]?.change, 2);
        expect(reloadedMatch.scores[testPlayer2.id]?.change, 1);
        expect(reloadedMatch.isTie, isFalse);
        expect(
          reloadedMatch.mvp.map((player) => player.id),
          containsAll([testPlayer1.id, testPlayer2.id]),
        );
      },
    );
  });
}
