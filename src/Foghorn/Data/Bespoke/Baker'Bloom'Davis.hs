{-|
Module      : Foghorn.Data.Bespoke.Baker'Bloom'Davis
Description : Baker–Bloom–Davis economic policy uncertainty measures for Foghorn DSL
Copyright   : (c) Rob Tumarkin, 2025
License     : Non-commercial (see LICENSE file)
Maintainer  : https://github.com/tumarkin
Stability   : experimental
Portability : portable

This module defines the variable set for the economic policy uncertainty (EPU)
measures of Baker, Bloom, and Davis (2016), represented as a GADT
('Baker'Bloom'DavisV'). Each constructor corresponds to a specific EPU index
or related component, indexed by an 'EconType' such as 'YearMonth_' or 'Float_'.

References:
  * Baker, S. R., Bloom, N., & Davis, S. J. (2016).
    "Measuring Economic Policy Uncertainty." *Quarterly Journal of Economics*,
    131(4), 1593–1636.
-}
module Foghorn.Data.Bespoke.Baker'Bloom'Davis where

import Foghorn.Base
import Prelude

-- | Generalized algebraic data type (GADT) of Baker'Bloom'Davis economic policy uncertainty.
data Baker'Bloom'DavisV (i :: EconIndices) (a :: EconType) where
    YearMonth :: Baker'Bloom'DavisV ('TimeSeries 'YearMonth_) 'YearMonth_
    MpuWorldNews :: Baker'Bloom'DavisV ('TimeSeries 'YearMonth_) 'Float_
    MpuWorldPapers :: Baker'Bloom'DavisV ('TimeSeries 'YearMonth_) 'Float_

deriving instance Show (Baker'Bloom'DavisV i a)
deriving instance Eq (Baker'Bloom'DavisV i a)
deriving instance Ord (Baker'Bloom'DavisV i a)
