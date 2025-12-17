
import { AnimatePresence } from 'framer-motion';
import { useGameState } from '@/hooks/useGameState';
import { AnimatedBackground } from '@/components/game/AnimatedBackground';
import { WelcomeScreen } from '@/components/game/WelcomeScreen';
import { ModeSelect } from '@/components/game/ModeSelect';
import { DifficultySelect } from '@/components/game/DifficultySelect';
import { NameInput } from '@/components/game/NameInput';
import { GamePlay } from '@/components/game/GamePlay';
import { WinScreen } from '@/components/game/WinScreen';
import { Leaderboard } from '@/components/game/Leaderboard';

const Index = () => {
  const {
    state,
    config,
    leaderboard,
    setPhase,
    setMode,
    setDifficulty,
    startGame,
    makeGuess,
    getHeatLevel,
    resetGame,
    saveToLeaderboard,
  } = useGameState();

  return (
    <div className="min-h-screen relative overflow-hidden">
      <AnimatedBackground />
      
      <div className="relative z-10 container mx-auto px-4 py-8">
        <AnimatePresence mode="wait">
          {state.phase === 'welcome' && (
            <WelcomeScreen
              key="welcome"
              onStart={() => setPhase('mode')}
              onLeaderboard={() => setPhase('leaderboard')}
            />
          )}

          {state.phase === 'mode' && (
            <ModeSelect
              key="mode"
              onSelect={(mode) => {
                setMode(mode);
                setPhase('difficulty');
              }}
              onBack={() => setPhase('welcome')}
            />
          )}

          {state.phase === 'difficulty' && (
            <DifficultySelect
              key="difficulty"
              onSelect={(diff) => {
                setDifficulty(diff);
                setPhase('name');
              }}
              onBack={() => setPhase('mode')}
            />
          )}

          {state.phase === 'name' && (
            <NameInput
              key="name"
              onSubmit={startGame}
              onBack={() => setPhase('difficulty')}
            />
          )}

          {state.phase === 'playing' && (
            <GamePlay
              key="playing"
              mode={state.mode}
              difficulty={state.difficulty}
              mode={state.mode}
              targetNumber={state.targetNumber}
              mode={state.mode}
              players={state.players}
              currentPlayer={state.currentPlayer}
              maxAttempts={config.maxAttempts}
              range={config.range}
              startTime={state.startTime}
              onGuess={makeGuess}
              getHeatLevel={getHeatLevel}
            />
          )}

          {state.phase === 'win' && (
            <WinScreen
              key="win"
              mode={state.mode}
              difficulty={state.difficulty}
              players={state.players}
              targetNumber={state.targetNumber}
              elapsedTime={state.elapsedTime}
              maxAttempts={config.maxAttempts}
              onPlayAgain={() => setPhase('mode')}
              onHome={resetGame}
              onLeaderboard={() => setPhase('leaderboard')}
              saveToLeaderboard={saveToLeaderboard}
            />
          )}

          {state.phase === 'leaderboard' && (
            <Leaderboard
              key="leaderboard"
              entries={leaderboard}
              onBack={resetGame}
            />
          )}
        </AnimatePresence>
      </div>
    </div>
  );
};

export default Index;