
(deftemplate cloud
  (slot height)
  (slot appearance)
  (slot precipitation)
  (slot color))

(deffacts cloud-data
  (cloud (height 4500) (appearance smooth) (precipitation no) (color other)))

(defrule identify-stratus
  (cloud (height ?h&:(<= ?h 1800)) (appearance smooth))
  =>
  (assert (identified))
  (printout t "Identified cloud: Stratus (Шаруваті хмари)" crlf))

(defrule identify-altostratus
  (cloud (height ?h&:(> ?h 1800)&:(<= ?h 6000)) (appearance smooth) (precipitation no))
  =>
  (assert (identified))
  (printout t "Identified cloud: Altostratus (Високо-шаруваті хмари)" crlf))

(defrule identify-nimbostratus
  (cloud (height ?h&:(> ?h 1800)&:(<= ?h 6000)) (appearance smooth) (precipitation yes) (color dark-gray))
  =>
  (assert (identified))
  (printout t "Identified cloud: Nimbostratus (Шарувато-дощові хмари)" crlf))

(defrule identify-cumulus
  (cloud (appearance rounded) (precipitation no))
  =>
  (assert (identified))
  (printout t "Identified cloud: Cumulus (Купчасті хмари)" crlf))

(defrule identify-cumulonimbus
  (cloud (appearance rounded) (precipitation yes) (color dark-gray))
  =>
  (assert (identified))
  (printout t "Identified cloud: Cumulonimbus (Купчасто-дощові хмари)" crlf))

(defrule identify-cirrus
  (cloud (height ?h&:(> ?h 6000)) (appearance wispy))
  =>
  (assert (identified))
  (printout t "Identified cloud: Cirrus (Перисті хмари)" crlf))

(defrule unidentified-cloud
  (cloud)
  (not (identified))
  =>
  (printout t "Cloud type cannot be identified unambiguously." crlf))
