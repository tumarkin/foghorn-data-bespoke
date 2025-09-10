{-|
Module      : Foghorn.Data.Bespoke.Edmans'Gabaix'Landier
Description : Edmans–Gabaix–Landier CEO incentive measures for Foghorn DSL
Copyright   : (c) Rob Tumarkin, 2025
License     : Non-commercial (see LICENSE file)
Maintainer  : https://github.com/tumarkin
Stability   : experimental
Portability : portable

This module defines the variable set for the CEO incentive measures of Edmans,
Gabaix, and Landier (2009), represented as a GADT ('Edmans'Gabaix'LandierV').
The 'ScaledWps' constructor is the scaled wealth–performance sensitivity
incentive measure.

References:
  * Edmans, A., Gabaix, X., & Landier, A. (2009). "A Calibrated Model of CEO
    Incentives." *Quarterly Journal of Economics*, 124(4), 1603–1647.
-}

module Foghorn.Data.Bespoke.Edmans'Gabaix'Landier where

import Foghorn.Base
import Prelude

-- | Generalized algebraic data type (GADT) of Edmans'Gabaix'Landier ScaledWps.
data Edmans'Gabaix'LandierV (i :: EconIndices) (a :: EconType) where
    ScaledWps :: Edmans'Gabaix'LandierV ('Panel 'Gvkey_ 'Datadate_) 'Float_

deriving instance Show (Edmans'Gabaix'LandierV i a)
deriving instance Eq (Edmans'Gabaix'LandierV i a)
deriving instance Ord (Edmans'Gabaix'LandierV i a)
