import qualified Data.Set as Set
import Data.Foldable (mapM_)

--Funcion que genera una lista de enteros multiplicados por un factor
multiplos :: Int -> Int -> Int -> [Int]
multiplos sta end factor = [x * factor | x <- [sta..end]]

main = do
    --Listas de numeros generadas con la funcion Multiplos
    let ls1 = multiplos 1 5 4
    let ls2 = multiplos 10 20 1  
    
    putStr "Listas de datos: \nLista 1:"
    print ls1
    putStr "Lista 2:"
    print ls2

    --Ambas listas se convierten a Sets, y se muestra el conjunto union e interseccion de ambos
    putStr "\nUnion de las listas:"
    print (Set.union (Set.fromList ls1) (Set.fromList ls2))
    putStr "\nInterseccion de las listas: "
    print (Set.intersection (Set.fromList ls1) (Set.fromList ls2))