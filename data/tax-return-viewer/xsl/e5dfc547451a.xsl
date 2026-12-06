<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pluc01-KTTSBD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL2"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC</b>
					</td>
					<td style="width:17% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>(<i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>)
                    </div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				<!-- end -->
				<tr>
					<td class="align-c" colspan="3">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[04] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						<b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>					
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[12] Tên đại lý thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[13] </b>Mã số thuế:
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[12] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[13] </b>Mã số thuế:
									</td>
								</tr>
							</xsl:if>
			</table>
		</div>
	</xsl:template>
     
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số  80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_KTTSBD">	
		<xsl:variable name="pl02" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_KTTSBD"/>
			<xsl:call-template name="tkhaiHeader-pluc01-KTTSBD">
		<xsl:with-param name="mauTKhai" select="'01-1/KTTSBĐ'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT SỐ THUẾ PHẢI NỘP ĐỐI VỚI HOẠT ĐỘNG KHAI THÁC TÀI SẢN BẢO ĐẢM TRONG THỜI GIAN CHỜ XỬ LÝ'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai thuế đối với hoạt động khai thác tài sản bảo đảm trong thời gian chờ xử lý mẫu số 01/KTTSBĐ)'"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
				<div> <b>I. Kê khai thay cho người nộp thuế có tài sản bảo đảm là tổ chức, doanh nghiệp</b> </div>	
							<br/>
					<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c" rowspan="2"><b>STT</b></td>
					<td class="align-c" rowspan="2"><b>Người nộp thuế có tài sản bảo đảm</b></td>
					<td class="align-c" rowspan="2"><b>Mã số thuế</b></td>
				<td class="align-c" colspan="2"><b>Hợp đồng</b></td>
				<td class="align-c" rowspan="2"><b>Số tiền thanh toán trong kỳ</b></td>
				<td class="align-c" rowspan="2"><b>Ngày thanh toán</b></td>
				<td class="align-c" colspan="2"><b>Thuế GTGT </b></td>
				<td class="align-c" colspan="2"><b>Thuế TNDN</b></td>
				<td class="align-c" rowspan="2"><b>Tổng số thuế phải nộp</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>Số</b></td>
				<td class="align-c"><b>Ngày/ tháng/ năm</b></td>
				<td class="align-c"><b>Giá tính thuế</b></td>
				<td class="align-c"><b>Thuế GTGT phải nộp</b></td>
				<td class="align-c"><b>Thu nhập tính thuế</b></td>
				<td class="align-c"><b>Thuế TNDN phải nộp</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c"><b>(3)</b></td>
				<td class="align-c"><b>(4)</b></td>
				<td class="align-c"><b>(5)</b></td>
				<td class="align-c"><b>(6)</b></td>
				<td class="align-c"><b>(7)</b></td>
				<td class="align-c"><b>(8)</b></td>
				<td class="align-c"><b>(9)</b></td>
				<td class="align-c"><b>(10)</b></td>
				<td class="align-c"><b>(11)</b></td>
				<td class="align-c"><b>(12)=(9)+(11)</b></td>
			</tr>
			 <xsl:for-each select="$pl02/KeKhaiThayToChuc/ChiTietKhaiThayToChuc">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="nNTCoTSBD"/></td>
							  <td class="align-c"><xsl:value-of select="maSoThue"/></td>
							  <td class="align-c"><xsl:value-of select="so"/></td>
							   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngay,'dd/mm/yyyy')"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienThanhToan)"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayThanhToan,'dd/mm/yyyy')"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTinhThue)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGTPhaiNop)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thuNhapTinhThue)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueTNDNPhaiNop)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongSoThuePhaiNop)"/></td>
							</tr>
							</xsl:for-each>	
			              <tr>
			              <td/>
			              <td><b>Cộng</b></td>
			               <td/>
			                <td/>
			                 <td/>
			                 <td/>
			                     <td/>
			                 <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayToChuc/tongCongGiaTinhThue)"/></b></td>
			                  
			                  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayToChuc/tongCongThueGTGTPN)"/></b></td>
			               
							
							
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayToChuc/tongCongThuNhapTT)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayToChuc/tongCongThueTNDNPN)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayToChuc/tongCongSoThuePN)"/></b></td>
							  </tr>
						
		</table>
		
		<div> <b> II. Kê khai thay cho người nộp thuế có tài sản bảo đảm là cá nhân</b> </div>	
							<br/>
					<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c" rowspan="2"><b>STT</b></td>
					<td class="align-c" rowspan="2"><b>Người nộp thuế có tài sản bảo đảm</b></td>
					<td class="align-c" rowspan="2"><b>Mã số thuế</b></td>
					<td class="align-c" rowspan="2"><b>Chứng minh thư/Thẻ căn cước (đối với NNT không có thông tin MST)</b></td>
				<td class="align-c" colspan="2"><b>Hợp đồng</b></td>
				<td class="align-r" rowspan="2"><b>Số tiền thanh toán trong kỳ</b></td>
				<td class="align-r" rowspan="2"><b>Ngày thanh toán</b></td>
				<td class="align-r" colspan="2"><b>Thuế GTGT </b></td>
				<td class="align-r" colspan="2"><b>Thuế TNCN</b></td>
				<td class="align-r" rowspan="2"><b>Tổng số thuế phải nộp</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>Số</b></td>
				<td class="align-c"><b>Ngày/ tháng/ năm</b></td>
				<td class="align-c"><b>Doanh thu tính thuế</b></td>
				<td class="align-c"><b>Thuế GTGT phải nộp</b></td>
				<td class="align-c"><b>Doanh thu tính thuế</b></td>
				<td class="align-c"><b>Thuế TNCN phải nộp</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c"><b>(3)</b></td>
				<td class="align-c"><b>(4)</b></td>
				<td class="align-c"><b>(5)</b></td>
				<td class="align-c"><b>(6)</b></td>
				<td class="align-c"><b>(7)</b></td>
				<td class="align-c"><b>(8)</b></td>
				<td class="align-c"><b>(9)</b></td>
				<td class="align-c"><b>(10)</b></td>
				<td class="align-c"><b>(11)</b></td>
				<td class="align-c"><b>(12)</b></td>
				<td class="align-c"><b>(13)=(10)+(12)</b></td>
			</tr>
			 <xsl:for-each select="$pl02/KeKhaiThayCaNhan/ChiTietKhaiThayCaNhan">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="nNTCoTSBD"/></td>
							  <td class="align-c"><xsl:value-of select="maSoThue"/></td>
							    <td class="align-c"><xsl:value-of select="soCMND_CCCD"/></td>
							  <td class="align-c"><xsl:value-of select="so"/></td>
							   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngay,'dd/mm/yyyy')"/></td>
							   <td class="align-c"><xsl:value-of select="ihtkk:formatNumber(soTienThanhToan)"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayThanhToan,'dd/mm/yyyy')"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(doanhThuGTGT)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGTPhaiNop)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(doanhThuTNCN)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueTNCNPhaiNop)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongSoThuePhaiNop)"/></td>
							</tr>
							</xsl:for-each>	
			                <tr>
			              <td/>
			              <td><b>Cộng</b></td>
			               <td/>
			                <td/>
			                 <td/>
			                 <td/>
			                 <td/>
			                 <td/>
			                 <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayCaNhan/tongCongDTTinhThueGTGT)"/></b></td>
			                  
			                  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayCaNhan/tongCongThueGTGTPN)"/></b></td>
			                   
							
							
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayCaNhan/tongCongDTTinhThueTNCN)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayCaNhan/tongCongThueTNCNPN)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/KeKhaiThayCaNhan/tongCongSoThuePN)"/></b></td>
							  </tr>
		</table>
</div>
</div>
	</xsl:if>
	<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>