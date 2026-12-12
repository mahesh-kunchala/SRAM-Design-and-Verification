class coverage;
bit rst;
bit wr;
bit rd;
bit [3:0]addr;
bit [7:0]din;
logic [7:0]dout;

covergroup sram_cg;
cp1: coverpoint rst {
			bins b1 ={0};
			bins b2 ={1};
}

cp2: coverpoint {wr,rd} {
			bins idle ={2'b00};
			bins write = {2'b10};
			bins read = {2'b01};
			bins write_and_read = {2'b11};
}

cp3: coverpoint addr {
			bins b0={0};
			bins b1={1};
			bins b2={2};
			bins b3={3};
			bins b4={4};
			bins b5={5};
			bins b6={6};
			bins b7={7};
			bins b8={8};
			bins b9={9};
			bins b10={10};
			bins b11={11};
			bins b12={12};
			bins b13={13};
			bins b14={14};
			bins b15={15};
}

cp4: coverpoint din iff (rst == 0 && wr == 1 && rd == 0) {
			bins zero = {0};
			bins maximum = {255};
			bins lower_range = {[1:127]};
			bins higher_range = {[128:254]};
}
	
cp5: coverpoint dout iff (rst==0 && wr==0 && rd==1) {
			bins read = {[0:255]};
}

cp6: coverpoint dout iff(rst==0 && wr==1 && rd==1) {
			bins unknown = {8'bxxxxxxxx};
}	

cp2_X_cp3: cross cp2, cp3 {

    ignore_bins idle =
        binsof(cp2) intersect {2'b00};

    ignore_bins write_and_read =
        binsof(cp2) intersect {2'b11};

}
			
endgroup

function new();
sram_cg=new();
endfunction

//sampling method
function void sample_data(
        bit rst,
        bit wr,
        bit rd,
        bit [3:0] addr,
        bit [7:0] din,
        logic [7:0] dout
    );

        this.rst  = rst;
        this.wr   = wr;
        this.rd   = rd;
        this.addr = addr;
        this.din  = din;
        this.dout = dout;

        sram_cg.sample();

    endfunction
endclass
