<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
    <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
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
	</xsl:template><xsl:template name="tkhaiHeader_PL_01_2_GTGT_TT89_goi_y">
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
	<xsl:template name="tkhaiFooter_01_GTGT_TT89_goi_y">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

		<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
		<div class="footer_div">
			<table>
				<tr>
					<td width="25%">
						<br/>
						<b>NGƯỜI TRỰC TIẾP THỰC HIỆN <br/> DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
					</td>
					<td colspan="1" width="30%"/>
					<td width="35%" class="align-c">
						<br/>
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
					</td>

				</tr>
				<tr>

					<td width="25%">
						Họ và tên: <br/> <br/>
						Chứng chỉ nghiệp vụ chuyên môn về thuế số:
					</td>
					<td colspan="1" width="30%">
						<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
						<br/> <br/>
						<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
					</td>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
						<td width="35%" class="align-c">
							<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
							<br/>
							<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="'Kèm theo Tờ khai mẫu số 01/GTGT'"/>
	  <!-- Phụ lục 01-2/GTGT TT80 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_2_GTGT"/>	
		<xsl:variable name="pl01_2" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_2_GTGT"/>
		<xsl:call-template name="tkhaiHeader_PL_01_2_GTGT_TT89_goi_y">
			<xsl:with-param name="mauTKhai" select="'01-2/GTGT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'BẢNG PHÂN BỔ SỐ THUẾ GIÁ TRỊ GIA TĂNG PHẢI NỘP ĐỐI VỚI HOẠT ĐỘNG SẢN XUẤT THỦY ĐIỆN'"/>
			<xsl:with-param name="ghiChuPL" select="' (Kèm theo Tờ khai mẫu số 01/GTGT)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                    <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Chỉ tiêu</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế/Mã địa điểm kinh doanh</b></td>
							<td class="align-c" colspan="2"><b>Địa bàn hoạt động sản suất, kinh doanh</b></td>
							<td class="align-c" rowspan="2"><b>Cơ quan thuế quản lý địa bàn nhận phân bổ</b></td>
							<td class="align-c" rowspan="2"><b>Số thuế GTGT phải nộp của nhà máy thủy điện</b></td>
							<td class="align-c" rowspan="2"><b>Tỷ lệ phân bổ (%)</b></td>
							<td class="align-c" rowspan="2"><b>Số thuế phải nộp</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Xã/phường/đặc khu</b></td>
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
							<td class="align-c"><b>[12]=[11]x[10]</b></td>
						</tr>
						<xsl:for-each select="$pl01_2/TenNhaMay">
							<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-l"><xsl:value-of select="sTT"/>.</td>
									<td class="align-l"><xsl:value-of select="ten_nhaMay"/></td>
									<td class="align-l"><xsl:value-of select="ma_nhaMay"/></td>
									<td/>
									<td/>
									<td/>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(ct10_a)"/></b></td>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(ct11_a)"/></b></td>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(ct12_a)"/></b></td>
								</tr>
	          				<xsl:for-each select="DiaBanPhanBo">
								<xsl:variable name="currentRows1" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="sTT"/></td>
									<td class="align-l"><xsl:value-of select="ct05"/></td>
									<td class="align-l"><xsl:value-of select="ct06"/></td>
									<td class="align-l"><xsl:value-of select="ten_xa"/></td>
									<td class="align-l"><xsl:value-of select="ct08_tinh_ten"/></td>
									<td class="align-l"><xsl:value-of select="ct09_cqt_ten"/></td>
									
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>				
								</tr>
							</xsl:for-each>	       				 
						</xsl:for-each>						 											
							<tr>
							    <td/>
							    <td class="align-l" colspan="5"><b>Cộng ([13]=∑[10]; [14]=∑[12])</b></td>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_2/ct13)"/></b></td>
								<td class="align-c">\</td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_2/ct14)"/></b></td>
  							</tr>
					</table>
			</div>

		</div>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
					<div class="ghichu">   
						<xsl:call-template name="tkhaiFooter_01_GTGT_TT89_goi_y"/>
					</div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		<div class="ghi-chu">
			<div class="ghi-chu-line">_________________________________________</div>
		    <div class="ghi-chu-title" style="font-weight: bold; text-decoration: underline;">Ghi chú:</div>
		    <div style="font-style: italic;">
			    <ol>
			        <li>
			            Cột chỉ tiêu [07], [08]: Khai tên xã/phường/đặc khu, tỉnh,thành phố nơi có văn phòng điều hành nhà máy thủy điện và nơi có nhà máy thủy điện. Trường hợp một nhà máy đóng trên nhiều xã/ phường/đặc khu do cùng một cơ quan thuế quản lý thì chọn 1 xã/phường/đặc khu trong các xã/phường/đặc khu nơi có nhà máy để kê khai vào chỉ tiêu này.
			        </li>
			        <li>
			            Cột chỉ tiêu [09]: Chỉ khai cơ quan thuế quản lý địa bàn nhận phân bổ.
			        </li>
			        <li>
			            Cột chỉ tiêu [10]: Người nộp thuế tự xác định số thuế giá trị gia tăng phải nộp của nhà máy thủy điện để kê khai vào chỉ tiêu [10a], [10b], các ô còn lại để trống.
			        </li>
			        <li>
			            Cột chỉ tiêu [11]: Khai tỷ lệ phân bổ cho từng tỉnh, thành phố theo tỷ lệ giá trị đầu tư nhà máy thủy điện trên từng tỉnh, thành phố.
			        </li>
			        <li>
			            Cột chỉ tiêu [12]: Số thuế phải nộp cho từng tỉnh/ thành phố, được xác định bằng số thuế phải nộp của nhà máy thủy điện nhân [x) với tỷ lệ phân bổ cho từng tỉnh/ thành phố.
			        </li>
			        <li>
			            Các trường hợp phân bổ theo Phụ lục này được thực hiện đến hết ngày 31/12/2026. 
			        </li>
			    </ol>
		    </div>
		</div>		
	</xsl:template>		
</xsl:stylesheet>