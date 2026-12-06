<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
		<xsl:param name="ghiChuPL1_"/>
		<tr>
			<td class="align-c" colspan="3" style="width:80%">
				<b>PHỤ LỤC</b>
			</td>
			<td style="width:15%" rowSpan="2">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>(<i>
							<xsl:value-of select="$moTaBieuMau_"/>
						</i>)
                    </div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="bketitle" colspan="3">
				<b>
					<xsl:value-of select="$tenPL_"/>
				</b>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL_"/>
				</i>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL1_"/>
				</i>
			</td>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_PL_01_TAIN_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[02] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[03]</b> Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="'Kèm theo tờ khai thuế tài nguyên mẫu số 01/TAIN hoặc tờ khai quyết toán thuế tài nguyên mẫu số 02/TAIN'"/>
	  <!-- Phụ lục 01-1/TAIN TT80 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_TAIN"/>	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_TAIN"/>
		<xsl:call-template name="tkhaiHeader_PL_01_TAIN_TT80">
			<xsl:with-param name="mauTKhai" select="'01-1/TAIN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'BẢNG PHÂN BỔ SỐ THUẾ TÀI NGUYÊN PHẢI NỘP ĐỐI VỚI HOẠT ĐỘNG SẢN XUẤT THỦY ĐIỆN'"/>
			<xsl:with-param name="ghiChuPL" select="' (Kèm theo tờ khai thuế tài nguyên mẫu số 01/TAIN hoặc tờ khai quyết toán thuế tài nguyên mẫu số 02/TAIN)'"/>
		</xsl:call-template>
		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                    <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Tên nhà máy thủy điện theo từng tỉnh</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế/Mã địa điểm kinh doanh</b></td>
							<td class="align-c" colspan="2"><b>Địa bàn hoạt động sản suất, kinh doanh</b></td>
							<td class="align-c" rowspan="2"><b>Cơ quan thuế quản lý địa bàn nhận phân bổ</b></td>
							<td class="align-c" rowspan="2"><b>Số thuế tài nguyên phải nộp của nhà máy thủy điện</b></td>
							<td class="align-c" rowspan="2"><b>Tỷ lệ phân bổ (%)</b></td>
							<td class="align-c" rowspan="2"><b>Số thuế phải nộp cho từng tỉnh</b></td>
							<td class="align-c" rowspan="2"><b>Số đã kê khai trong năm</b></td>
							<td class="align-c" rowspan="2"><b>Chênh lệch giữa số phải nộp quyết toán và số đã kê khai </b></td>
							
						</tr>
						<tr>
							<td class="align-c"><b>Huyện</b></td>
							<td class="align-c"><b>Tỉnh</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>[04]</b></td>
							<td class="align-c"><b>[05]</b></td>
							<td class="align-c"><b>[06]</b></td>
							<td class="align-c"><b>[07]</b></td>
							<td class="align-c"><b>[08]</b></td>
							<td class="align-c"><b>[09]</b></td>
							<td class="align-c"><b>[10]</b></td>
							<td class="align-c"><b>[11]</b></td>
							<td class="align-c"><b>[12]=[11] x[10]</b></td>
							<td class="align-c"><b>[13]</b></td>
							<td class="align-c"><b>[14]</b></td>
						</tr>
						<xsl:for-each select="$pl01/TenNhaMay">
							<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-l"><xsl:value-of select="$currentRows"/>.</td>
									<td class="align-l"><xsl:value-of select="ten_nhaMay"/></td>
									<td class="align-l"><xsl:value-of select="ma_nhaMay"/></td>
									<td/>
									<td/>
									<td/>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(ct10_a)"/></b></td>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(ct11_a)"/></b></td>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(ct12_a)"/></b></td>&gt;
									<td/>
									<td/>
								</tr>
	          				<xsl:for-each select="DiaBanPhanBo">
								<xsl:variable name="currentRows1" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows1"/></td>
									<td class="align-l"><xsl:value-of select="ct05"/></td>
									<td class="align-l"><xsl:value-of select="ct06"/></td>
									<td class="align-l"><xsl:value-of select="ct07_huyen_ten"/></td>
									<td class="align-l"><xsl:value-of select="ct08_tinh_ten"/></td>
									<td class="align-l"><xsl:value-of select="ct09_cqt_ten"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>	
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>					
								</tr>
							</xsl:for-each>	       				 
						</xsl:for-each>						 											
							<tr>
							    <td/>
							    <td class="align-l" colspan="5"><b>Cộng ([15]=∑[10]; [16]=∑[12])</b></td>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct15)"/></b></td>
								<td/>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct16)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct17)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct18)"/></b></td>
  							</tr>
					</table>
			</div>

		</div>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
					<div class="ghichu">   
						<xsl:call-template name="tkhaiFooter_TT80"/>
					</div>
					<div><b>        <u><i>Ghi chú:</i></u></b></div>
					<div><i>        1. Tại cột chỉ tiêu [07], [08]: Khai tên huyện, tỉnh nơi có văn phòng điều hành nhà máy thủy điện và nơi có lòng hồ thủy điện. Trường hợp lòng hồ thủy điện của một nhà máy thủy điện trên nhiều huyện do cùng một cơ quan thuế quản lý thì chọn 1 huyện trong các huyện nơi có nhà máy để kê khai vào chỉ tiêu này.</i></div>
					<div><i>        2. Tại cột chỉ tiêu [09]: Chỉ khai cơ quan thuế quản lý địa bàn nhận phân bổ.</i></div>
					<div><i>        3. Cột chỉ tiêu [10]: Khai số thuế tài nguyên phải nộp của nhà máy thủy điện để kê khai vào chỉ tiêu [10a], [10b], các ô còn lại để trống, người nộp thuế phải xác định số thuế tài nguyên phải nộp của nhà máy thủy điện.</i></div>
					<div><i>        4. Cột chỉ tiêu [11]: Khai tỷ lệ phân bổ cho từng tỉnh.</i></div>
					<div><i>        5. Cột chỉ tiêu [12]: Số thuế phải nộp cho từng tỉnh được xác định bằng số thuế phải nộp của nhà máy thủy điện nhân (x) với tỷ lệ phân bổ cho từng tỉnh./.</i></div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>