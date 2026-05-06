import nave.*
object neo {
    var energia = 100

    method esElegido() {
      return true
    }

    method saltar() {
      energia = energia - (energia / 2)
    }

    method vitalidad() {
      return energia * 0.10
    }

    method bajarDeLaNave() { nave.bajarPasajeros(self)}
}

object morfeo {
    var property vitalidad = 8
    var estaCansado = false

    method esElegido() {
        return false
    }

    method saltar() {
        estaCansado = not estaCansado
        vitalidad = vitalidad - 1
    }
}

object trinity {
    method vitalidad() = 0

    method saltar() {

    }

    method esElegido() {
        return false
    }
}