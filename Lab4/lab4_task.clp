(deftemplate cloud
  (slot height)
  (slot appearance)
  (slot precipitation)
  (slot color))

(deffacts cloud-data
  (cloud (height 4500) (appearance smooth) (precipitation no) (color other)))

(deffunction identify-cloud (?height ?appearance ?precipitation ?color)
  (if (and (<= ?height 1800) (eq ?appearance smooth)) then
    (printout t "Identified cloud: Stratus (Шаруваті хмари)" crlf)
  else
    (if (and (> ?height 1800) (<= ?height 6000) (eq ?appearance smooth) (eq ?precipitation no)) then
      (printout t "Identified cloud: Altostratus (Високо-шаруваті хмари)" crlf)
    else
      (if (and (> ?height 1800) (<= ?height 6000) (eq ?appearance smooth) (eq ?precipitation yes) (eq ?color dark-gray)) then
        (printout t "Identified cloud: Nimbostratus (Шарувато-дощові хмари)" crlf)
      else
        (if (and (eq ?appearance rounded) (eq ?precipitation no)) then
          (printout t "Identified cloud: Cumulus (Купчасті хмари)" crlf)
        else
          (if (and (eq ?appearance rounded) (eq ?precipitation yes) (eq ?color dark-gray)) then
            (printout t "Identified cloud: Cumulonimbus (Купчасто-дощові хмари)" crlf)
          else
            (if (and (> ?height 6000) (eq ?appearance wispy)) then
              (printout t "Identified cloud: Cirrus (Перисті хмари)" crlf)
            else
              (printout t "Cloud type cannot be identified unambiguously." crlf))))))))

(defrule process-cloud
  (cloud (height ?height)
         (appearance ?appearance)
         (precipitation ?precipitation)
         (color ?color))
  =>
  (identify-cloud ?height ?appearance ?precipitation ?color))