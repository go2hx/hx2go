package haxe.atomic;

private class AtomicObjectValue<T:{}> {

    public var mutex: go.sync.Mutex;
    public var value: T;

    public function new(value: T) {
        this.value = value;
    }

}

private typedef AtomicObjectData<T:{}> = AtomicObjectValue<T>;

abstract AtomicObject<T:{}>(AtomicObjectData<T>) {

    public function new(value: T): Void {
        this = new AtomicObjectData(value);
    }

    public function compareExchange(expected: T, replacement: T): T {
        this.mutex.lock();
        var current = this.value;
        if (current == expected) {
            this.value = replacement;
        }
        this.mutex.unlock();

        return current;
    }

    public function exchange(value: T): T {
        this.mutex.lock();
        var current = this.value;
        this.value = value;
        this.mutex.unlock();

        return current;
    }

    public function load(): T {
        this.mutex.lock();
        var current = this.value;
        this.mutex.unlock();

        return current;
    }

    public function store(value: T): T {
        this.mutex.lock();
        this.value = value;
        this.mutex.unlock();

        return value;
    }

}