<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_GTGT_TT89_goi_y">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01a]</b> Tên hoạt động sản xuất kinh doanh: <xsl:value-of select="$tkchinh/ten_NganhNghe"/>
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
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] </b>Mã số thuế: 
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07]  </b>Mã số thuế:
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<tr>
					<td colspan="3">
						<b>[09]</b> Tên đơn vị phụ thuộc/địa điểm kinh doanh của hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở chính: 
                            <xsl:value-of select="$tkchinh/Header/ct09"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[10]</b> Mã số thuế đơn vị phụ thuộc/Mã số địa điểm kinh doanh:
                            <xsl:value-of select="$tkchinh/Header/ct10"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[11]</b> Địa chỉ nơi có hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở chính:
					</td>
				</tr>
				<tr>
					<td>
						<b>     [11a]</b> Xã/ phường/ đặc khu:  
                            <xsl:value-of select="$tkchinh/Header/DiaChiHDSXKDKhacTinhNDTSC/ct11a_phuongXa_ten"/>
					</td>
					<td>
						<b>[11c] </b>Tỉnh/Thành phố:
                            <xsl:value-of select="$tkchinh/Header/DiaChiHDSXKDKhacTinhNDTSC/ct11c_tinhTP_ten"/>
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
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_GTGT_TT89_goi_y">
		<xsl:with-param name="mauTKhai" select="'01/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với người nộp thuế tính thuế theo phương pháp khấu trừ có hoạt động sản xuất kinh doanh)'"/>
	 </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content"> 
			<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
		 <table class="tkhai_table">
             <tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c" colspan="2"><b>Chỉ tiêu</b></td>
				<td class="align-c" colspan="2"><b>Giá trị hàng hóa, dịch vụ<br/>(chưa có thuế giá trị gia tăng)</b></td>
				<td class="align-c" colspan="2"><b>Thuế giá trị gia tăng</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>A</b></td>
				<td class="align-l" colspan="2"><b>Không phát sinh hoạt động mua, bán trong kỳ </b>(đánh dấu "X")</td>
				<td class="align-c"><b>[21]</b></td>
				<td class="align-c" colspan="3">
						     <xsl:if test="$tkchinh/ct21 = 'true'"> [x]</xsl:if>
							 <xsl:if test="$tkchinh/ct21 = 'false'">[]</xsl:if>			
							 <xsl:if test="$tkchinh/ct21 = '1'"> [x]</xsl:if>
							 <xsl:if test="$tkchinh/ct21 = '0'">[]</xsl:if>	
				</td>			
			 </tr>
			 <tr>
				<td class="align-c"><b>B</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng còn được khấu trừ kỳ trước chuyển sang</b></td>
				<td class="align-c"><b>[22]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
			 </tr>
			  <tr>
				<td class="align-c"><b>C</b></td>
				<td class="align-l" colspan="6"><b>Kê khai thuế giá trị gia tăng phải nộp ngân sách nhà nước</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>I</b></td>
				<td class="align-l" colspan="6"><b>Hàng hoá, dịch vụ mua vào trong kỳ</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>1</b></td>
				<td class="align-l" colspan="2">Giá trị và thuế giá trị gia tăng của hàng hóa, dịch vụ mua vào</td>
				<td class="align-c"><b>[23]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/GiaTriVaThueGTGTHHDVMuaVao/ct23)"/></td>
     			<td class="align-c"><b>[24]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/GiaTriVaThueGTGTHHDVMuaVao/ct24)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b/></td>
				<td class="align-l" colspan="2">Trong đó: hàng hóa nhập khẩu</td>
				<td class="align-c"><b>[23a]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaDichVuNhapKhau/ct23a)"/></td>
     			<td class="align-c"><b>[24a]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaDichVuNhapKhau/ct24a)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>2</b></td>
				<td class="align-l" colspan="4">Thuế giá trị gia tăng của hàng hóa, dịch vụ mua vào được khấu trừ kỳ này</td>
			 	<td class="align-c"><b>[25]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>II</b></td>
				<td class="align-l" colspan="6"><b>Hàng hoá, dịch vụ bán ra trong kỳ</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>1</b></td>
				<td class="align-l" colspan="2">Hàng hóa, dịch vụ bán ra không chịu thuế giá trị gia tăng</td>
				<td class="align-c"><b>[26]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
				<td colspan="2"/>
			 </tr>
			 <tr>
				<td class="align-c"><b>2</b></td>
				<td class="align-l" colspan="2">Hàng hóa, dịch vụ bán ra chịu thuế giá trị gia tăng<br/>([27]=[29]+[30]+[32]+[32a]-[32b]; [28]=[31]+[33])</td>
				<td class="align-c"><b>[27]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVBRaChiuThueGTGT/ct27)"/></td>
     			<td class="align-c"><b>[28]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVBRaChiuThueGTGT/ct28)"/></td>
			 </tr>
			 <tr>
				<td class="align-c">a</td>
				<td class="align-l" colspan="2">Hàng hoá, dịch vụ bán ra chịu thuế suất 0%</td>
				<td class="align-c"><b>[29]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
				<td colspan="2"/>
			 </tr>
			 <tr>
				<td class="align-c">b</td>
				<td class="align-l" colspan="2">Hàng hoá, dịch vụ bán ra chịu thuế suất 5%</td>
				<td class="align-c"><b>[30]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVBRaChiuTSuat5/ct30)"/></td>
     			<td class="align-c"><b>[31]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVBRaChiuTSuat5/ct31)"/></td>
			 </tr>
			 <tr>
				<td class="align-c">c</td>
				<td class="align-l" colspan="2">Hàng hoá, dịch vụ bán ra chịu thuế suất 10%</td>
				<td class="align-c"><b>[32]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVBRaChiuTSuat10/ct32)"/></td>
     			<td class="align-c"><b>[33]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVBRaChiuTSuat10/ct33)"/></td>
			 </tr>
			 <tr>
				<td class="align-c">d</td>
				<td class="align-l" colspan="2">Hàng hoá, dịch vụ bán ra không kê khai tính nộp thuế</td>
				<td class="align-c"><b>[32a]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32a)"/></td>
				<td colspan="2"/>
     		 </tr>
			 <tr>
				<td class="align-c">e</td>
				<td class="align-l" colspan="2">Hàng hoá, dịch vụ bán ra không tính vào giá tính thuế giá trị gia tăng</td>
				<td class="align-c"><b>[32b]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32b)"/></td>
				<td colspan="2"/>
     		 </tr>     		
			 <tr>
				<td class="align-c"><b>3</b></td>
				<td class="align-l" colspan="2">Hàng hoá, dịch vụ bán ra không thuộc phạm vi điều chỉnh của pháp luật thuế giá trị gia tăng</td>
				<td class="align-c"><b>[34a]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34a)"/></td>
     			<td class="align-c" colspan="2"/>

			 </tr>     		  
			 <tr>
				<td class="align-c"><b>4</b></td>
				<td class="align-l" colspan="2">Tổng doanh thu và thuế giá trị gia tăng của hàng hóa, dịch vụ bán ra<br/>([34]=[26]+[27]+[34a]; [35]=[28])</td>
				<td class="align-c"><b>[34]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TongDThuVaThueGTGTHHDVBRa/ct34)"/></td>
     			<td class="align-c"><b>[35]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TongDThuVaThueGTGTHHDVBRa/ct35)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>III</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng phát sinh trong kỳ ([36]=[35]-[25])</b></td>
				<td class="align-c"><b>[36]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>IV</b></td>
				<td class="align-l" colspan="6"><b>Điều chỉnh tăng, giảm thuế giá trị gia tăng còn được khấu trừ của các kỳ trước</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>1</b></td>
				<td class="align-l" colspan="4">Điều chỉnh giảm </td>
				<td class="align-c"><b>[37]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>2</b></td>
				<td class="align-l" colspan="4">Điều chỉnh tăng </td>
				<td class="align-c"><b>[38]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>V</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng nhận bàn giao được khấu trừ trong kỳ</b></td>
				<td class="align-c"><b>[39a]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39a)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>VI</b></td>
				<td class="align-l" colspan="6"><b>Xác định nghĩa vụ thuế giá trị gia tăng phải nộp trong kỳ:</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>1</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng phải nộp của hoạt động sản xuất kinh doanh trong kỳ <br/>{[40a]=([36]-[22]+[37]-[38]-[39a]) ≥ 0}</b></td>
				<td class="align-c"><b>[40a]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40a)"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>2</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng mua vào của dự án đầu tư được bù trừ với thuế GTGT còn phải nộp của hoạt động sản xuất kinh doanh cùng kỳ tính thuế ([40b]≤[40a])</b></td>
				<td class="align-c"><b>[40b]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40b)"/></td>
			 </tr>
		 	 <tr>
				<td class="align-c"><b>3</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng còn phải nộp trong kỳ ([40]=[40a]-[40b])</b></td>
				<td class="align-c"><b>[40]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></td>
			 </tr>
             <tr>
				<td class="align-c"><b>4</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng chưa khấu trừ hết kỳ này <br/>{[41]=([36]-[22]+[37]-[38]-[39a]) ≤ 0}</b></td>
				<td class="align-c"><b>[41]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></td>
			 </tr>
             <tr>
				<td class="align-c"><b>4.1</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng đề nghị hoàn ([42] ≤ [41])</b></td>
				<td class="align-c"><b>[42]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></td>
			 </tr>
             <tr>
				<td class="align-c"><b>4.2</b></td>
				<td class="align-l" colspan="4"><b>Thuế giá trị gia tăng còn được khấu trừ chuyển kỳ sau ([43]=[41]-[42])</b></td>
				<td class="align-c"><b>[43]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct43)"/></td>
			 </tr>
 		</table>	
	    </div>
        </div>	
		<table style="page-break-inside: avoid; width: 100%;">
			<tr>
				<td>	   
					<xsl:call-template name="tkhaiFooter_01_GTGT_TT89_goi_y"/>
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
			            Chỉ tiêu [01a]: Người nộp thuế lựa chọn một trong các hoạt động sau:
			            <ul style="list-style-type: none; padding-left: 20px;">
			                <li>- Hoạt động sản xuất kinh doanh thông thường</li>
			                <li>- Hoạt động xổ số kiến thiết, xổ số điện toán</li>
			                <li>- Hoạt động khai thác dầu khí</li>
			                <li>- Dự án đầu tư cơ sở hạ tầng, nhà để chuyển nhượng khác địa bàn tỉnh nơi đóng trụ sở chính</li>
			                <li>- Nhà máy sản xuất điện khác địa bàn tỉnh nơi đóng trụ sở chính.</li>
			            </ul>
			        </li>
			        <li>
			            Chỉ tiêu [09], [10], [11]:
			            Khai thông tin của đơn vị phụ thuộc, địa điểm kinh doanh đóng tại địa phương khác tỉnh nơi đóng trụ sở chính.
			            Trường hợp có nhiều đơn vị phụ thuộc, địa điểm kinh doanh đóng trên nhiều xã/phường/đặc khu do Thuế tỉnh/thành phố quản lý thì chọn 1 đơn vị đại diện để kê khai vào chỉ tiêu này.
			            Trường hợp có nhiều đơn vị phụ thuộc, địa điểm kinh doanh đóng trên nhiều xã/phường/đặc khu do Thuế cơ sở quản lý thì chọn 1 đơn vị đại diện cho xã/phường/đặc khu do Thuế cơ sở quản lý để kê khai vào chỉ tiêu này.
			        </li>
			        <li>
			            Chỉ tiêu [32b]:
			            Khai giá trị hàng hóa, dịch vụ thuộc trường hợp không tính vào giá tính thuế giá trị gia tăng theo quy định của pháp luật thuế giá trị gia tăng.
			        </li>
			
			        <li>
			            Chỉ tiêu [34a]:
			            Khai doanh thu của hàng hóa, dịch vụ theo quy định tại khoản 2 Điều 40 Nghị định số 181/2025/NĐ-CP ngày 01/07/2025 của Chính phủ và các văn bản sửa đổi, bổ sung.
			        </li>
			        <li>
			            Chỉ tiêu [37] và [38]:
			            <ul style="list-style-type: none; padding-left: 20px;">
			                <li>- 
			                    Trường hợp hàng hóa, dịch vụ mua trả chậm, trả góp có giá trị hàng hóa, dịch vụ mua từ 05 triệu đồng trở lên,
			                    cơ sở kinh doanh kê khai, điều chỉnh giảm số thuế giá trị gia tăng đầu vào được khấu trừ đối với phần giá trị hàng hóa,
			                    dịch vụ không có chứng từ thanh toán không dùng tiền mặt vào chỉ tiêu [37] kỳ tính thuế phát sinh nghĩa vụ thanh toán
			                    theo hợp đồng, phụ lục hợp đồng (không phải khai bổ sung hồ sơ khai thuế).
			                    Trường hợp sau khi điều chỉnh, cơ sở kinh doanh có chứng từ thanh toán không dùng tiền mặt thì cơ sở kinh doanh được kê khai,
			                    khấu trừ số thuế giá trị gia tăng đầu vào đối với phần giá trị hàng hóa, dịch vụ có chứng từ thanh toán không dùng tiền mặt
			                    vào chỉ tiêu [38] kỳ tính thuế có chứng từ thanh toán không dùng tiền mặt.
			                </li>
			                <li>- 
			                    Trường hợp người nộp thuế phát hiện số thuế giá trị gia tăng đầu vào khi kê khai, khấu trừ bị sai, sót
			                    thực hiện khai vào chỉ tiêu [37] hoặc [38] tháng, quý phát hiện sai, sót nếu việc khai thuế được thực hiện vào
			                    tháng, quý phát sinh thuế giá trị gia tăng đầu vào bị sai, sót làm giảm số tiền thuế phải nộp hoặc chỉ làm tăng
			                    hoặc giảm số thuế giá trị gia tăng còn được khấu trừ chuyển kỳ sau (không phải khai bổ sung hồ sơ khai thuế).
			                </li>
			                <li>- 
			                    Trường hợp người mua nhận được hóa đơn điều chỉnh, hóa đơn thay thế thuộc các trường hợp theo quy định tại
			                    khoản 5 Điều 10 Thông tư số 91/2026/TT-BTC ngày 30/6/2026 của Bộ Tài chính thì kê khai vào chỉ tiêu [37] hoặc [38]
			                    của kỳ tính thuế nhận được hóa đơn điều chỉnh, hóa đơn thay thế (không phải khai bổ sung hồ sơ khai thuế).
			                </li>
			                <li>- 
			                    Trường hợp người nộp thuế chuyển đổi phương pháp tính thuế từ phương pháp khấu trừ thuế sang phương pháp trực tiếp
			                    trên doanh thu thì kê khai điều chỉnh giảm số thuế giá trị gia tăng chưa được khấu trừ hết vào chỉ tiêu [37]
			                    tại kỳ tính thuế cuối cùng trước khi chuyển đổi phương pháp tính thuế (không phải khai bổ sung hồ sơ khai thuế).
			                </li>
			                <li>- 
			                    Các trường hợp khác thực hiện theo quy định tại Điều 12 Nghị định số 252/2026/NĐ-CP ngày 30/6/2026
			                    và Phụ lục II Thông tư này.
			                </li>
			            </ul>
			        </li>
			        <li>
			            Chỉ tiêu [39a]:
			            Khai số thuế giá trị gia tăng còn được khấu trừ chưa đề nghị hoàn của dự án đầu tư chuyển cho người nộp thuế là chủ đầu tư
			            hoặc người nộp thuế khác do chủ đầu tư giao quản lý hoạt động kinh doanh tiếp tục khấu trừ (là số thuế giá trị gia tăng
			            còn được khấu trừ, không đủ điều kiện hoàn, không hoàn mà người nộp thuế đã kê khai riêng tờ khai thuế dự án đầu tư)
			            khi dự án đầu tư đi vào hoạt động hoặc số thuế giá trị gia tăng còn được khấu trừ của hoạt động sản xuất kinh doanh
			            của đơn vị phụ thuộc khi chấm dứt hoạt động, hoặc số thuế giá trị gia tăng còn được khấu trừ của hoạt động sản xuất
			            kinh doanh của người nộp thuế bị chia, tách, sáp nhập, hợp nhất.
			        </li>
			        <li>
			            Chỉ tiêu [40b]:
			            Khai tổng số thuế giá trị gia tăng đã khai tại chỉ tiêu [28a] và [28b] của Tờ khai thuế mẫu số 02/GTGT.
			        </li>
			    </ol>
		    </div>
		</div>	
	</xsl:template>	

		
</xsl:stylesheet>