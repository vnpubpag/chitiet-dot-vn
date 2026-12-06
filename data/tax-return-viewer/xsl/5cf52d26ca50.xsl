<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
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
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_GTGT_TT80">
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
							<b>[06] Tên đại lý thuế (nếu có): </b>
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
							<b>[06] Tên đại lý thuế (nếu có): </b>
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
						<b>     [11a]</b> Phường/xã:  
                            <xsl:value-of select="$tkchinh/Header/DiaChiHDSXKDKhacTinhNDTSC/ct11a_phuongXa_ten"/>
					</td>
					<td>
						<b>[11b]</b> Quận/Huyện:  
                            <xsl:value-of select="$tkchinh/Header/DiaChiHDSXKDKhacTinhNDTSC/ct11b_quanHuyen_ten"/>
					</td>
					<td>
						<b>[11c] </b>Tỉnh/Thành phố:
                            <xsl:value-of select="$tkchinh/Header/DiaChiHDSXKDKhacTinhNDTSC/ct11c_tinhTP_ten"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_GTGT_TT80">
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
				<td class="align-l" colspan="2">Trong đó: hàng hóa, dịch vụ nhập khẩu</td>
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
				<td class="align-l" colspan="2">Hàng hóa, dịch vụ bán ra chịu thuế giá trị gia tăng<br/>([27]=[29]+[30]+[32]+[32a]; [28]=[31]+[33])</td>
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
				<td class="align-l" colspan="2">Hàng hoá, dịch vụ bán ra không tính thuế</td>
				<td class="align-c"><b>[32a]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32a)"/></td>
				<td colspan="2"/>
     		 </tr>
			 <tr>
				<td class="align-c"><b>3</b></td>
				<td class="align-l" colspan="2">Tổng doanh thu và thuế giá trị gia tăng của hàng hóa, dịch vụ bán ra<br/>([34]=[26]+[27]; [35]=[28])</td>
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
<table style="page-break-inside: avoid;">
	<tr>
		<td>	   
			<xsl:call-template name="tkhaiFooter"/>
			<div id="sigDiv"/>
		</td>
</tr>
</table>		
	</xsl:template>	

		
</xsl:stylesheet>