import go.Error;
import go.Errors;

class Pricing {

    var total: Float = 0;

    public function new() {}

    @:go.Export
    public function add(price: Float, quantity: Int): Error {
        if (quantity < 1) {
            return Errors._new("Invalid quantity!");
        }

        total += price * quantity;

        return null;
    }

    @:go.Export
    public function getTotal(): Float {
        return total > 100 ? total * 0.9 : total; // 10% off above 100
    }

    @:go.Export
    public function describe(customer: String): String {
        return '$customer pays ${getTotal()}';
    }

}

function main() {}