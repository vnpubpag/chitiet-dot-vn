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
	</xsl:template><xsl:template name="tkhaiHeader_PL_01_6_1_GTGT_TT89_goi_y">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<xsl:param name="ghiChuPL1"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
					<xsl:with-param name="ghiChuPL1_" select="$ghiChuPL1"/>
				</xsl:call-template>
				<tr>
					<td class="align-c"><b>[01a]</b> Hoạt động phân bổ: 
						[X] Đơn vị phụ thuộc, địa điểm kinh doanh là cơ sở sản xuất.
						<br/>                                                [  ] Đơn vị phụ thuộc kinh doanh dịch vụ viễn thông cước trả sau.
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01b]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[05]</b> Mã số thuế: 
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
		<xsl:variable name="ghiChuPL" select="'(Trừ hoạt động sản xuất thủy điện, hoạt động kính doanh xổ số điện toán)'"/>
		<xsl:variable name="ghiChuPL1" select="'(Kèm theo Tờ khai mẫu số 01/GTGT)'"/>
	  <!-- Phụ lục 01-6/GTGT TT80 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_6_GTGT"/>	
		<xsl:variable name="pl01_6_1" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_6_GTGT_CSSX"/>
		<xsl:call-template name="tkhaiHeader_PL_01_6_1_GTGT_TT89_goi_y">
			<xsl:with-param name="mauTKhai" select="'01-6/GTGT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'BẢNG PHÂN BỔ SỐ THUẾ GIÁ TRỊ GIA TĂNG PHẢI NỘP'"/>
			<xsl:with-param name="ghiChuPL" select="'(Trừ hoạt động sản xuất thủy điện, hoạt động kính doanh xổ số điện toán)'"/>
			<xsl:with-param name="ghiChuPL1" select="'(Kèm theo Tờ khai mẫu số 01/GTGT)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                    <table class="tkhai_table">
						<tr>
							<td class="align-l" colspan="9"><b>Số thuế phải nộp của cơ sở sản xuất</b></td>
							<td class="align-c"><b>[06]</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_6_GTGT_CSSX/ct06)"/></b></td>
						</tr>
						<tr>
							<td class="align-l" colspan="9"><b>Tổng doanh thu chưa có thuế giá trị gia tăng của sản phẩm sản xuất ra</b></td>
							<td class="align-c"><b>[07]</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_6_GTGT_CSSX/ct07)"/></b></td>
						</tr>
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Chỉ tiêu </b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế/Mã địa điểm kinh doanh (nếu có)</b></td>
							<td class="align-c" colspan="2"><b>Địa bàn hoạt động sản xuất, kinh doanh</b></td>
							<td class="align-c" rowspan="2"><b>Cơ quan thuế quản lý địa bàn nhận phân bổ</b></td>
							<td class="align-c" colspan="3"><b>Doanh thu sản phẩm sản xuất của cơ sở sản xuất</b></td>
							<td class="align-c" rowspan="2"><b>Số thuế phải nộp cho từng tỉnh nơi có cơ sở sản xuất</b></td>
							<td class="align-c" rowspan="2"><b>Số thuế phải nộp cho từng tỉnh nơi có cơ sở sản xuất trong trường hợp [06] &lt; ([19]+[20]) </b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Xã/phường/đặc khu</b></td>
							<td class="align-c"><b>Tỉnh</b></td>
							<td class="align-c"><b>Hàng hóa chịu thuế suất 5%</b></td>
							<td class="align-c"><b>Hàng hóa chịu thuế suất 10%</b></td>
							<td class="align-c"><b>Tổng</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>[08]</b></td>
							<td class="align-c"><b>[09]</b></td>
							<td class="align-c"><b>[10]</b></td>
							<td class="align-c"><b>[11]</b></td>
							<td class="align-c"><b>[12]</b></td>
							<td class="align-c"><b>[13]</b></td>
							<td class="align-c"><b>[14]</b></td>
							<td class="align-c"><b>[15]</b></td>
							<td class="align-c"><b>[16]=[14]+[15]</b></td>
							<td class="align-c"><b>[17]=1%x[14]+2%x[15]</b></td>
							<td class="align-c"><b>[21]=([06]x([16]/[07])</b></td>
						</tr>
						<xsl:for-each select="$pl01_6_1/NoiDungBangPhanBo">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct09"/></td>
							  <td class="align-l"><xsl:value-of select="ct10"/></td>
							  <td class="align-l"><xsl:value-of select="ten_xa"/></td>
							  <td class="align-l"><xsl:value-of select="ct12_tinh_ten"/></td>
							  <td class="align-l"><xsl:value-of select="ct13_cqt_ten"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct17)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct21)"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<xsl:for-each select="$pl01_6_1/cong_ct18">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-l" colspan="5"><b>Cộng theo từng tỉnh [18];  [22]</b></td>
									<td class="align-l" colspan="4"><xsl:value-of select="ct18_tinh_ten"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct18)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct22)"/></td>
								</tr>
							</xsl:for-each>	
                        </tr>
						<tr>
							<td class="align-l" colspan="9"><b>Cộng các tỉnh [19]=∑[18]; [23]=∑[22]</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_6_1/CongCacTinh/ct19)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_6_1/CongCacTinh/ct23)"/></b></td>
						</tr>
						<tr>
							<td class="align-l" colspan="9"><b>Số thuế phải nộp cho nơi NNT đóng trụ sở chính <br/>([20]=[06]-[19] hoặc [24]=[06]-[23])</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_6_1/SoThuePhaiNop/ct20)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_6_1/SoThuePhaiNop/ct24)"/></b></td>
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
			            Chỉ tiêu [01a]: Người nộp thuế lựa chọn một trong hai hoạt động phân bổ sau:
			            <ul style="list-style-type: none; padding-left: 20px;">
			                <li>- Đơn vị phụ thuộc, địa điểm kinh doanh là cơ sở sản xuất và cơ sở sản xuất điện mặt trời mái nhà.</li>
			                <li>- Đơn vị phụ thuộc kinh doanh dịch vụ viễn thông cước trả sau.</li>
			            </ul>
			        </li>
			        <li>
			            Chỉ tiêu [06], [07]:
			            <ul style="list-style-type: none; padding-left: 20px;">
			                <li>- Trường hợp lựa chọn phân bổ cho cơ sở sản xuất: Người nộp thuế tự xác định số thuế phải nộp và doanh thu chưa có thuế GTGT của cơ sở sản xuất nhưng không được lớn hơn số thuế phải nộp và tổng doanh thu chưa có thuế giá trị gia tăng trên tờ khai thuế giá trị gia tăng mẫu số 01/GTGT.</li>
			                <li>- Trường hợp lựa chọn phân bổ cho kinh doanh dịch vụ viễn thông cước trả sau: Người nộp thuế tự xác định số thuế phải nộp của dịch vụ viễn thông cước trả sau tại chỉ tiêu [06] nhưng không được lớn hơn số thuế phải nộp trên tờ khai thuế giá trị gia tăng mẫu số 01/GTGT, chỉ tiêu [07] để trống.</li>
			            </ul>
			        </li>
			        <li>
			        	Chỉ tiêu [11], [12]: Khai tên xã/phường/đặc khu, tỉnh nơi có đơn vị phụ thuộc, địa điểm kinh doanh khác tỉnh, thành phố với nơi đóng trụ sở chính.
			        </li>
			        <li>
			        	Các trường hợp phân bổ theo Phụ lục này được thực hiện đến hết ngày 31/12/2026. 
			        </li>
			    </ol>
		    </div>
		</div>			
	</xsl:template>		
</xsl:stylesheet>