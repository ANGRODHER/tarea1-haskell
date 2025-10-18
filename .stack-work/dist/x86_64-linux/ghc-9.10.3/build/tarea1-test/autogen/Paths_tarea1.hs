{-# LANGUAGE CPP #-}
{-# LANGUAGE NoRebindableSyntax #-}
#if __GLASGOW_HASKELL__ >= 810
{-# OPTIONS_GHC -Wno-prepositive-qualified-module #-}
#endif
{-# OPTIONS_GHC -fno-warn-missing-import-lists #-}
{-# OPTIONS_GHC -w #-}
module Paths_tarea1 (
    version,
    getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir,
    getDataFileName, getSysconfDir
  ) where


import qualified Control.Exception as Exception
import qualified Data.List as List
import Data.Version (Version(..))
import System.Environment (getEnv)
import Prelude


#if defined(VERSION_base)

#if MIN_VERSION_base(4,0,0)
catchIO :: IO a -> (Exception.IOException -> IO a) -> IO a
#else
catchIO :: IO a -> (Exception.Exception -> IO a) -> IO a
#endif

#else
catchIO :: IO a -> (Exception.IOException -> IO a) -> IO a
#endif
catchIO = Exception.catch

version :: Version
version = Version [0,1,0,0] []

getDataFileName :: FilePath -> IO FilePath
getDataFileName name = do
  dir <- getDataDir
  return (dir `joinFileName` name)

getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir :: IO FilePath




bindir, libdir, dynlibdir, datadir, libexecdir, sysconfdir :: FilePath
bindir     = "/home/angrodher/labLenguaje/tarea1/.stack-work/install/x86_64-linux/26ebe241ee69df8e11332162d816ecc7622887acf5aa1f3b92b9355968696fc1/9.10.3/bin"
libdir     = "/home/angrodher/labLenguaje/tarea1/.stack-work/install/x86_64-linux/26ebe241ee69df8e11332162d816ecc7622887acf5aa1f3b92b9355968696fc1/9.10.3/lib/x86_64-linux-ghc-9.10.3-b4c3/tarea1-0.1.0.0-FBC0Sh76R721lhMX5EgoZ9-tarea1-test"
dynlibdir  = "/home/angrodher/labLenguaje/tarea1/.stack-work/install/x86_64-linux/26ebe241ee69df8e11332162d816ecc7622887acf5aa1f3b92b9355968696fc1/9.10.3/lib/x86_64-linux-ghc-9.10.3-b4c3"
datadir    = "/home/angrodher/labLenguaje/tarea1/.stack-work/install/x86_64-linux/26ebe241ee69df8e11332162d816ecc7622887acf5aa1f3b92b9355968696fc1/9.10.3/share/x86_64-linux-ghc-9.10.3-b4c3/tarea1-0.1.0.0"
libexecdir = "/home/angrodher/labLenguaje/tarea1/.stack-work/install/x86_64-linux/26ebe241ee69df8e11332162d816ecc7622887acf5aa1f3b92b9355968696fc1/9.10.3/libexec/x86_64-linux-ghc-9.10.3-b4c3/tarea1-0.1.0.0"
sysconfdir = "/home/angrodher/labLenguaje/tarea1/.stack-work/install/x86_64-linux/26ebe241ee69df8e11332162d816ecc7622887acf5aa1f3b92b9355968696fc1/9.10.3/etc"

getBinDir     = catchIO (getEnv "tarea1_bindir")     (\_ -> return bindir)
getLibDir     = catchIO (getEnv "tarea1_libdir")     (\_ -> return libdir)
getDynLibDir  = catchIO (getEnv "tarea1_dynlibdir")  (\_ -> return dynlibdir)
getDataDir    = catchIO (getEnv "tarea1_datadir")    (\_ -> return datadir)
getLibexecDir = catchIO (getEnv "tarea1_libexecdir") (\_ -> return libexecdir)
getSysconfDir = catchIO (getEnv "tarea1_sysconfdir") (\_ -> return sysconfdir)



joinFileName :: String -> String -> FilePath
joinFileName ""  fname = fname
joinFileName "." fname = fname
joinFileName dir ""    = dir
joinFileName dir fname
  | isPathSeparator (List.last dir) = dir ++ fname
  | otherwise                       = dir ++ pathSeparator : fname

pathSeparator :: Char
pathSeparator = '/'

isPathSeparator :: Char -> Bool
isPathSeparator c = c == '/'
